package com.duastella.app

import android.app.PendingIntent
import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.view.View
import android.widget.RemoteViews
import org.json.JSONObject
import java.text.DateFormatSymbols
import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Locale

// The "Month" home-screen widget (lib/services/month_widget.dart): this month
// as a calendar, Monday first, with a tick on every day whose goal blocks
// were all done in Hoy. The app stores which days had goal blocks, all done
// ("done") or not ("partial"), as JSON through `MainActivity` (`updateMonth`).
// Which day is today, and so which "partial" days were missed, comes from the
// clock here: the 30-minute update moves to a new day or month by itself.
class MonthWidgetProvider : AppWidgetProvider() {
    companion object {
        private const val PREFS = "month_widget"
        private const val KEY_JSON = "json"

        // Stores the JSON sent by Dart and redraws every widget.
        fun store(context: Context, json: String) {
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .edit().putString(KEY_JSON, json).apply()
            updateAll(context)
        }

        fun updateAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(
                ComponentName(context, MonthWidgetProvider::class.java))
            for (id in ids) update(context, manager, id)
        }

        private fun update(context: Context, manager: AppWidgetManager, widgetId: Int) {
            val views = RemoteViews(context.packageName, R.layout.month_widget)
            views.setOnClickPendingIntent(R.id.widget_root, openApp(context))
            views.removeAllViews(R.id.weekdays)
            views.removeAllViews(R.id.grid)

            val json = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)
                .getString(KEY_JSON, null)
            val data = try {
                if (json == null) null else JSONObject(json)
            } catch (e: Exception) {
                null
            }

            // Today's plan day: past midnight of usable hours that run past
            // it, still the day before (not missed yet).
            val dayFormat = SimpleDateFormat("yyyy-MM-dd", Locale.US)
            val todayKey = PlanDay.now(data?.optInt("nextDayUntil", -1) ?: -1).first
            val cal = Calendar.getInstance()
            dayFormat.parse(todayKey)?.let { cal.time = it }
            val todayDay = cal.get(Calendar.DAY_OF_MONTH)
            views.setTextViewText(R.id.title,
                SimpleDateFormat("LLLL yyyy", Locale.getDefault()).format(cal.time)
                    .replaceFirstChar { it.titlecase(Locale.getDefault()) })

            if (data == null || !data.optBoolean("premium", false)) {
                views.setViewVisibility(R.id.locked, View.VISIBLE)
                views.setViewVisibility(R.id.month, View.GONE)
                manager.updateAppWidget(widgetId, views)
                return
            }
            views.setViewVisibility(R.id.locked, View.GONE)
            views.setViewVisibility(R.id.month, View.VISIBLE)

            // Weekday initials, Monday first (the app's weeks start on Monday).
            val names = DateFormatSymbols.getInstance(Locale.getDefault()).shortWeekdays
            for (dow in WEEK) {
                val cell = cell(context)
                cell.setTextViewText(R.id.cell,
                    names[dow].take(1).uppercase(Locale.getDefault()))
                cell.setTextColor(R.id.cell, color(context, R.color.today_widget_muted))
                views.addView(R.id.weekdays, cell)
            }

            val days = data.optJSONObject("days")
            cal.set(Calendar.DAY_OF_MONTH, 1)
            // Blank cells before the 1st: 0 on a Monday, 6 on a Sunday.
            val lead = (cal.get(Calendar.DAY_OF_WEEK) + 5) % 7
            val length = cal.getActualMaximum(Calendar.DAY_OF_MONTH)
            val weeks = (lead + length + 6) / 7
            for (w in 0 until weeks) {
                val row = RemoteViews(context.packageName, R.layout.month_widget_row)
                for (i in 0 until 7) {
                    val day = w * 7 + i - lead + 1
                    val cell = cell(context)
                    if (day in 1..length) {
                        cal.set(Calendar.DAY_OF_MONTH, day)
                        val state = days?.optString(dayFormat.format(cal.time), "") ?: ""
                        drawDay(context, cell, day, state, todayDay)
                    }
                    row.addView(R.id.row, cell)
                }
                views.addView(R.id.grid, row)
            }
            manager.updateAppWidget(widgetId, views)
        }

        private val WEEK = intArrayOf(Calendar.MONDAY, Calendar.TUESDAY,
            Calendar.WEDNESDAY, Calendar.THURSDAY, Calendar.FRIDAY,
            Calendar.SATURDAY, Calendar.SUNDAY)

        private fun cell(context: Context) =
            RemoteViews(context.packageName, R.layout.month_widget_cell)

        // A day of the month: a tick when its goals were done, red when a
        // past day was left unfinished, a ring around today, else its number
        // (dimmed once it's past).
        private fun drawDay(context: Context, cell: RemoteViews, day: Int,
                            state: String, today: Int) {
            when {
                state == "done" -> {
                    cell.setTextViewText(R.id.cell, "✓")
                    cell.setTextColor(R.id.cell, color(context, R.color.today_widget_text))
                    cell.setInt(R.id.cell, "setBackgroundResource",
                        R.drawable.month_widget_done)
                }
                day == today -> {
                    cell.setTextViewText(R.id.cell, day.toString())
                    cell.setTextColor(R.id.cell, color(context, R.color.today_widget_text))
                    cell.setInt(R.id.cell, "setBackgroundResource",
                        R.drawable.month_widget_today)
                }
                day < today && state == "partial" -> {
                    cell.setTextViewText(R.id.cell, day.toString())
                    cell.setTextColor(R.id.cell, color(context, R.color.month_widget_missed))
                }
                else -> {
                    cell.setTextViewText(R.id.cell, day.toString())
                    cell.setTextColor(R.id.cell, color(context,
                        if (day < today) R.color.today_widget_muted
                        else R.color.today_widget_text))
                }
            }
        }

        private fun color(context: Context, id: Int) = context.getColor(id)

        private fun openApp(context: Context): PendingIntent {
            val intent = Intent(context, MainActivity::class.java).apply {
                action = Intent.ACTION_VIEW
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP
            }
            return PendingIntent.getActivity(context, 0, intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
        }
    }

    override fun onUpdate(context: Context, manager: AppWidgetManager, appWidgetIds: IntArray) {
        for (id in appWidgetIds) update(context, manager, id)
    }
}
