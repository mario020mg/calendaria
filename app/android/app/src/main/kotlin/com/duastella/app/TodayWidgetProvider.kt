package com.duastella.app

import android.app.AlarmManager
import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.SystemClock
import android.view.View
import android.widget.RemoteViews
import org.json.JSONObject
import java.util.Locale

// The "Today" home-screen widget (lib/services/today_widget.dart): the next
// blocks of today's plan, with their times and a "now" marker. The app
// stores the plan as JSON through `MainActivity` (`updateToday`); the widget
// picks the next blocks by the clock itself and redraws every 15 minutes.
// The block going on now has a "Done" button, handled in the background by
// `WidgetBackground` without opening the app.
class TodayWidgetProvider : AppWidgetProvider() {
    companion object {
        private const val PREFS = "today_widget"
        private const val KEY_JSON = "json"
        private const val ACTION_TICK = "com.duastella.app.TODAY_WIDGET_TICK"
        private const val ACTION_DONE = "com.duastella.app.TODAY_WIDGET_DONE"
        const val EXTRA_BLOCK_ID = "widgetBlockId"
        const val EXTRA_DAY = "widgetDay"

        private val ROWS = intArrayOf(R.id.row0, R.id.row1, R.id.row2)
        private val TIMES = intArrayOf(R.id.time0, R.id.time1, R.id.time2)
        private val TITLES = intArrayOf(R.id.title0, R.id.title1, R.id.title2)
        private val NOWS = intArrayOf(R.id.now0, R.id.now1, R.id.now2)
        private val DONES = intArrayOf(R.id.done0, R.id.done1, R.id.done2)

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
            for (id in ids) update(context, manager, id)
        }

        private fun update(context: Context, manager: AppWidgetManager, widgetId: Int) {
            val views = RemoteViews(context.packageName, R.layout.today_widget)
            val json = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .getString(KEY_JSON, null)
            val data = try {
                if (json == null) null else JSONObject(json)
            } catch (e: Exception) {
                null
            }
            views.setOnClickPendingIntent(R.id.widget_root, openApp(context, 0, null, null))
            for (r in ROWS) views.setViewVisibility(r, View.GONE)

            if (data == null || !data.optBoolean("premium", false)) {
                views.setViewVisibility(R.id.locked, View.VISIBLE)
                views.setViewVisibility(R.id.empty, View.GONE)
                manager.updateAppWidget(widgetId, views)
                return
            }
            views.setViewVisibility(R.id.locked, View.GONE)

            // Past midnight of usable hours that run past it, still the day
            // before's plan, with "now" past minute 1440 of it.
            val (today, now) = PlanDay.now(data.optInt("nextDayUntil", -1))
            val day = data.optString("day")
            val blocks = data.optJSONArray("blocks")
            var shown = 0
            if (day == today && blocks != null) {
                for (i in 0 until blocks.length()) {
                    if (shown == ROWS.size) break
                    val b = blocks.getJSONObject(i)
                    val start = b.optInt("start")
                    val end = b.optInt("end")
                    // Next blocks: the one going on and the ones still ahead.
                    if (end <= now || b.optBoolean("done", false)) continue
                    val id = b.optInt("id")
                    views.setViewVisibility(ROWS[shown], View.VISIBLE)
                    views.setTextViewText(TIMES[shown], "${hhmm(start)}–${hhmm(end)}")
                    views.setTextViewText(TITLES[shown], b.optString("title"))
                    val current = start <= now
                    views.setViewVisibility(NOWS[shown],
                        if (current) View.VISIBLE else View.GONE)
                    views.setOnClickPendingIntent(ROWS[shown],
                        openApp(context, id + 1, id, day))
                    // Only the block going on now can be marked done here.
                    views.setViewVisibility(DONES[shown],
                        if (current) View.VISIBLE else View.GONE)
                    if (current) {
                        views.setOnClickPendingIntent(DONES[shown], markDone(context, id, day))
                    }
                    shown++
                }
            }
            views.setViewVisibility(R.id.empty, if (shown == 0) View.VISIBLE else View.GONE)
            manager.updateAppWidget(widgetId, views)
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

        private fun tick(context: Context): PendingIntent =
            PendingIntent.getBroadcast(context, 0,
                Intent(context, TodayWidgetProvider::class.java).setAction(ACTION_TICK),
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
    }

    override fun onUpdate(context: Context, manager: AppWidgetManager, appWidgetIds: IntArray) {
        for (id in appWidgetIds) update(context, manager, id)
        // Alarms don't survive a reboot; onUpdate runs again after one.
        scheduleTicks(context)
    }

    override fun onEnabled(context: Context) = scheduleTicks(context)

    // updatePeriodMillis is clamped to 30 minutes, so an inexact alarm keeps
    // the "now" marker and the next blocks fresh every 15 minutes.
    private fun scheduleTicks(context: Context) {
        val alarms = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarms.setInexactRepeating(AlarmManager.ELAPSED_REALTIME,
            SystemClock.elapsedRealtime() + AlarmManager.INTERVAL_FIFTEEN_MINUTES,
            AlarmManager.INTERVAL_FIFTEEN_MINUTES, tick(context))
    }

    override fun onDisabled(context: Context) {
        val alarms = context.getSystemService(Context.ALARM_SERVICE) as AlarmManager
        alarms.cancel(tick(context))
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
