package com.duastella.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Bundle
import android.os.SystemClock
import android.view.View
import android.widget.RemoteViews
import org.json.JSONObject
import java.text.SimpleDateFormat
import java.util.Locale

// The "Today" home-screen widget (lib/services/today_widget.dart). A header
// with the date and the day's progress (one dot per block, filled when
// done, and "done/total"); a card for the block going on now, or the next
// one when nothing is, in its goal's colour, with a live countdown (a
// Chronometer, so it ticks without waking the app), how far the block has
// gone and a round "done" button; then as many of the next blocks as the
// widget's height fits. When every block is done it says the day is
// complete. The app stores the plan as JSON through `MainActivity`
// (`updateToday`); the widget picks the blocks by the clock itself, redraws
// every 15 minutes and at the next block change. The "done" button is
// handled in the background by `WidgetBackground` without opening the app.
class TodayWidgetProvider : AppWidgetProvider() {
    companion object {
        private const val PREFS = "today_widget"
        private const val KEY_JSON = "json"
        private const val ACTION_TICK = "com.duastella.app.TODAY_WIDGET_TICK"
        private const val ACTION_DONE = "com.duastella.app.TODAY_WIDGET_DONE"
        const val EXTRA_BLOCK_ID = "widgetBlockId"
        const val EXTRA_DAY = "widgetDay"

        // Request codes of the two redraw alarms: the 15-minute repeating
        // one and the one-shot at the next block change.
        private const val TICK_REPEATING = 0
        private const val TICK_CHANGE = 1

        // Heights (dp) the row count is worked out from; they match
        // layout/today_widget.xml and today_widget_row.xml.
        private const val CHROME_DP = 22 + 24 + 4
        private const val CARD_DP = 8 + 72
        private const val ROW_DP = 36
        private const val MAX_ROWS = 8
        // More blocks than this show only "done/total", without dots.
        private const val MAX_DOTS = 12

        // Stores the JSON sent by Dart and redraws every widget.
        fun store(context: Context, json: String) {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().putString(KEY_JSON, json).apply()
            updateAll(context)
        }

        fun updateAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(
                ComponentName(context, TodayWidgetProvider::class.java))
            var change: Long? = null
            for (id in ids) change = update(context, manager, id) ?: change
            if (ids.isNotEmpty()) scheduleChange(context, change)
        }

        // Draws widget [widgetId]. Returns the elapsed-realtime moment of the
        // next block change (the current block ends or the next starts), or
        // null when there is none today.
        private fun update(context: Context, manager: AppWidgetManager, widgetId: Int): Long? {
            val views = RemoteViews(context.packageName, R.layout.today_widget)
            val json = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .getString(KEY_JSON, null)
            val data = try {
                if (json == null) null else JSONObject(json)
            } catch (e: Exception) {
                null
            }
            views.setOnClickPendingIntent(R.id.widget_root, openApp(context, 0, null, null))
            views.removeAllViews(R.id.list)
            for (v in intArrayOf(R.id.card, R.id.card_done, R.id.empty, R.id.complete,
                    R.id.dots_done, R.id.dots_left, R.id.header_count)) {
                views.setViewVisibility(v, View.GONE)
            }

            if (data == null || !data.optBoolean("premium", false)) {
                views.setTextViewText(R.id.header_title, context.getString(R.string.today_widget_title))
                views.setViewVisibility(R.id.locked, View.VISIBLE)
                manager.updateAppWidget(widgetId, views)
                return null
            }
            views.setViewVisibility(R.id.locked, View.GONE)

            // Past midnight of usable hours that run past it, still the day
            // before's plan, with "now" past minute 1440 of it.
            val (today, now) = PlanDay.now(data.optInt("nextDayUntil", -1))
            val day = data.optString("day")
            val all = data.optJSONArray("blocks")
            val blocks = if (day == today && all != null)
                (0 until all.length()).map { all.getJSONObject(it) } else emptyList()
            views.setTextViewText(R.id.header_title, header(context, day, today))

            // The day's progress: one dot per block, filled when done.
            val total = blocks.size
            val done = blocks.count { it.optBoolean("done", false) }
            if (total > 0) {
                views.setViewVisibility(R.id.header_count, View.VISIBLE)
                views.setTextViewText(R.id.header_count, "$done/$total")
                if (total <= MAX_DOTS) {
                    dots(views, R.id.dots_done, done)
                    dots(views, R.id.dots_left, total - done)
                }
            }
            if (total > 0 && done == total) {
                views.setViewVisibility(R.id.complete, View.VISIBLE)
                manager.updateAppWidget(widgetId, views)
                return null
            }

            // Next blocks: the one going on and the ones still ahead.
            val ahead = blocks.filter {
                it.optInt("end") > now && !it.optBoolean("done", false)
            }
            if (ahead.isEmpty()) {
                views.setViewVisibility(R.id.empty, View.VISIBLE)
                manager.updateAppWidget(widgetId, views)
                return null
            }

            // Seconds already gone in this minute, so the countdown is exact.
            val secondOfMinute = (System.currentTimeMillis() / 1000 % 60).toInt()
            fun msUntil(minute: Int) = ((minute - now) * 60L - secondOfMinute) * 1000L

            val first = ahead[0]
            val start = first.optInt("start")
            val end = first.optInt("end")
            val id = first.optInt("id")
            val current = start <= now
            views.setViewVisibility(R.id.card, View.VISIBLE)
            views.setTextViewText(R.id.card_title, first.optString("title"))
            views.setInt(R.id.card_bar, "setColorFilter", colorOf(context, first))
            views.setOnClickPendingIntent(R.id.card, openApp(context, id + 1, id, day))
            val untilChange = msUntil(if (current) end else start)
            views.setChronometer(R.id.card_timer,
                SystemClock.elapsedRealtime() + untilChange,
                context.getString(if (current) R.string.today_widget_left
                    else R.string.today_widget_starts_in),
                true)
            views.setChronometerCountDown(R.id.card_timer, true)
            if (current) {
                views.setTextViewText(R.id.card_label, context.getString(R.string.today_widget_now))
                views.setViewVisibility(R.id.card_progress, View.VISIBLE)
                val length = (end - start).coerceAtLeast(1)
                views.setProgressBar(R.id.card_progress, 100,
                    ((now - start) * 100 / length).coerceIn(0, 100), false)
                // Only the block going on now can be marked done here.
                views.setViewVisibility(R.id.card_done, View.VISIBLE)
                views.setOnClickPendingIntent(R.id.card_done, markDone(context, id, day))
            } else {
                views.setTextViewText(R.id.card_label, context.getString(R.string.today_widget_next))
                views.setViewVisibility(R.id.card_progress, View.GONE)
            }

            // As many of the following blocks as the widget's height fits.
            val rows = rowsFor(manager.getAppWidgetOptions(widgetId))
            for (b in ahead.drop(1).take(rows)) {
                val rowId = b.optInt("id")
                val row = RemoteViews(context.packageName, R.layout.today_widget_row)
                row.setInt(R.id.row_dot, "setColorFilter", colorOf(context, b))
                row.setTextViewText(R.id.row_time, hhmm(b.optInt("start")))
                row.setTextViewText(R.id.row_title, b.optString("title"))
                row.setOnClickPendingIntent(R.id.row, openApp(context, rowId + 1, rowId, day))
                views.addView(R.id.list, row)
            }
            manager.updateAppWidget(widgetId, views)
            return SystemClock.elapsedRealtime() + untilChange
        }

        // "Hoy · lun 9" for today's plan; just "Hoy" when there is none.
        private fun header(context: Context, day: String, today: String): String {
            val title = context.getString(R.string.today_widget_title)
            if (day != today) return title
            return try {
                val date = SimpleDateFormat("yyyy-MM-dd", Locale.US).parse(day) ?: return title
                val label = SimpleDateFormat("EEE d", Locale("es")).format(date).replace(".", "")
                "$title · $label"
            } catch (e: Exception) {
                title
            }
        }

        private fun dots(views: RemoteViews, viewId: Int, count: Int) {
            if (count <= 0) return
            views.setViewVisibility(viewId, View.VISIBLE)
            views.setTextViewText(viewId, "●".repeat(count))
        }

        // The block's goal colour (ARGB from Dart), or the accent for a
        // block with no goal.
        private fun colorOf(context: Context, block: JSONObject): Int =
            if (block.has("color") && !block.isNull("color")) block.getLong("color").toInt()
            else context.getColor(R.color.today_widget_accent)

        // How many rows fit under the card. The launcher reports the size
        // in dp; in portrait the height is the max one. Unknown: three.
        private fun rowsFor(options: Bundle?): Int {
            val height = options?.getInt(AppWidgetManager.OPTION_APPWIDGET_MAX_HEIGHT) ?: 0
            if (height <= 0) return 3
            return ((height - CHROME_DP - CARD_DP) / ROW_DP).coerceIn(0, MAX_ROWS)
        }

        // Clock time; minutes past 1440 (after midnight) show as 00:30.
        private fun hhmm(minutes: Int) =
            String.format(Locale.US, "%02d:%02d", minutes / 60 % 24, minutes % 60)

        // Opens MainActivity, on block [blockId] of [day] when given. Each
        // row needs its own request code so the extras aren't shared.
        private fun openApp(context: Context, requestCode: Int, blockId: Int?, day: String?): PendingIntent {
            val intent = Intent(context, MainActivity::class.java).apply {
                action = Intent.ACTION_VIEW
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP
                if (blockId != null && day != null) {
                    putExtra(EXTRA_BLOCK_ID, blockId)
                    putExtra(EXTRA_DAY, day)
                }
            }
            return PendingIntent.getActivity(context, requestCode, intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
        }

        // The "Done" button of block [blockId]: a broadcast back to this
        // provider (onReceive), one request code per block.
        private fun markDone(context: Context, blockId: Int, day: String): PendingIntent {
            val intent = Intent(context, TodayWidgetProvider::class.java).apply {
                action = ACTION_DONE
                putExtra(EXTRA_BLOCK_ID, blockId)
                putExtra(EXTRA_DAY, day)
            }
            return PendingIntent.getBroadcast(context, blockId + 1, intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
        }

        // Shows block [blockId] done right away, before Dart has saved it
        // and pushed the plan again.
        private fun showDone(context: Context, blockId: Int) {
            val prefs = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
            val json = prefs.getString(KEY_JSON, null) ?: return
            try {
                val data = JSONObject(json)
                val blocks = data.optJSONArray("blocks") ?: return
                for (i in 0 until blocks.length()) {
                    val b = blocks.getJSONObject(i)
                    if (b.optInt("id") == blockId) b.put("done", true)
                }
                store(context, data.toString())
            } catch (e: Exception) {
                // Dart's push redraws it anyway.
            }
        }

        private fun tick(context: Context, requestCode: Int): PendingIntent =
            PendingIntent.getBroadcast(context, requestCode,
                Intent(context, TodayWidgetProvider::class.java).setAction(ACTION_TICK),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)

        // A redraw at [at] (elapsed realtime), when the current block ends or
        // the next one starts, so "AHORA" moves on time. Within a minute of
        // it, which needs no exact-alarm permission. Null cancels it.
        private fun scheduleChange(context: Context, at: Long?) {
            val alarms = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
            val pending = tick(context, TICK_CHANGE)
            if (at == null) {
                alarms.cancel(pending)
                return
            }
            alarms.setWindow(AlarmManager.ELAPSED_REALTIME, at + 1000, 60_000, pending)
        }
    }

    override fun onUpdate(context: Context, manager: AppWidgetManager, appWidgetIds: IntArray) {
        updateAll(context)
        // Alarms don't survive a reboot; onUpdate runs again after one.
        scheduleTicks(context)
    }

    // Resized: more or fewer rows fit.
    override fun onAppWidgetOptionsChanged(context: Context, manager: AppWidgetManager,
                                           appWidgetId: Int, newOptions: Bundle) {
        updateAll(context)
    }

    override fun onEnabled(context: Context) = scheduleTicks(context)

    // updatePeriodMillis is clamped to 30 minutes, so an inexact alarm keeps
    // the progress and the next blocks fresh every 15 minutes.
    private fun scheduleTicks(context: Context) {
        val alarms = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarms.setInexactRepeating(AlarmManager.ELAPSED_REALTIME,
            SystemClock.elapsedRealtime() + AlarmManager.INTERVAL_FIFTEEN_MINUTES,
            AlarmManager.INTERVAL_FIFTEEN_MINUTES, tick(context, TICK_REPEATING))
    }

    override fun onDisabled(context: Context) {
        val alarms = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarms.cancel(tick(context, TICK_REPEATING))
        alarms.cancel(tick(context, TICK_CHANGE))
    }

    override fun onReceive(context: Context, intent: Intent) {
        super.onReceive(context, intent)
        when (intent.action) {
            ACTION_TICK -> updateAll(context)
            ACTION_DONE -> {
                val id = intent.getIntExtra(EXTRA_BLOCK_ID, -1)
                val day = intent.getStringExtra(EXTRA_DAY) ?: return
                if (id < 0) return
                showDone(context, id)
                // Marks it done in Dart, as the app does, without opening it
                // (WidgetBackground runs `todayWidgetDone` in main.dart).
                val pending = goAsync()
                WidgetBackground.run(context, "todayWidgetDone",
                    listOf(id.toString(), day)) { pending.finish() }
            }
        }
    }
}
