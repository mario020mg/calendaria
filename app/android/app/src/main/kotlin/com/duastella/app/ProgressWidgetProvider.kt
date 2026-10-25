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
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

// The "Progress" home-screen widget (lib/services/progress_widget.dart): one
// goal's indicator progress (percentage + bar) and its reps due today. The
// app stores every goal's progress as JSON through `MainActivity`
// (`updateProgress`); each widget shows the goal picked for its
// appWidgetId in `ProgressWidgetConfigureActivity`.
class ProgressWidgetProvider : AppWidgetProvider() {
    companion object {
        private const val PREFS = "progress_widget"
        private const val KEY_JSON = "json"

        // Stores the JSON sent by Dart and redraws every widget.
        fun store(context: Context, json: String) {
            prefs(context).edit().putString(KEY_JSON, json).apply()
            updateAll(context)
        }

        // The last JSON sent by Dart, or null if none (or unreadable).
        fun data(context: Context): JSONObject? {
            val json = prefs(context).getString(KEY_JSON, null) ?: return null
            return try {
                JSONObject(json)
            } catch (e: Exception) {
                null
            }
        }

        // Remembers that widget [widgetId] shows goal [goalId].
        fun setGoal(context: Context, widgetId: Int, goalId: Int) {
            prefs(context).edit().putInt(goalKey(widgetId), goalId).apply()
        }

        fun updateAll(context: Context) {
            val manager = AppWidgetManager.getInstance(context)
            val ids = manager.getAppWidgetIds(
                ComponentName(context, ProgressWidgetProvider::class.java))
            for (id in ids) update(context, manager, id)
        }

        fun update(context: Context, manager: AppWidgetManager, widgetId: Int) {
            val views = RemoteViews(context.packageName, R.layout.progress_widget)
            views.setOnClickPendingIntent(R.id.widget_root, openApp(context, widgetId))
            views.setViewVisibility(R.id.content, View.GONE)
            views.setViewVisibility(R.id.missing, View.GONE)
            views.setViewVisibility(R.id.locked, View.GONE)

            val data = data(context)
            if (data == null || !data.optBoolean("premium", false)) {
                views.setViewVisibility(R.id.locked, View.VISIBLE)
                manager.updateAppWidget(widgetId, views)
                return
            }

            val goalId = prefs(context).getInt(goalKey(widgetId), -1)
            var goal: JSONObject? = null
            val goals = data.optJSONArray("goals")
            if (goals != null) {
                for (i in 0 until goals.length()) {
                    val g = goals.getJSONObject(i)
                    if (g.optInt("id", -1) == goalId) goal = g
                }
            }
            if (goal == null) {
                views.setViewVisibility(R.id.missing, View.VISIBLE)
                manager.updateAppWidget(widgetId, views)
                return
            }

            views.setViewVisibility(R.id.content, View.VISIBLE)
            val pct = goal.optInt("pct").coerceIn(0, 100)
            views.setTextViewText(R.id.name, goal.optString("name"))
            views.setTextViewText(R.id.pct,
                context.getString(R.string.progress_widget_pct, pct))
            views.setProgressBar(R.id.bar, 100, pct, false)

            // Today's reps only count while the data is today's.
            val today = SimpleDateFormat("yyyy-MM-dd", Locale.US).format(Date())
            val due = goal.optString("due", "0")
            val dueText = if (data.optString("day") != today || due == "0") {
                context.getString(R.string.progress_widget_no_due)
            } else {
                context.getString(R.string.progress_widget_due,
                    goal.optString("done", "0"), due)
            }
            views.setTextViewText(R.id.due, dueText)
            manager.updateAppWidget(widgetId, views)
        }

        private fun prefs(context: Context) =
            context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

        private fun goalKey(widgetId: Int) = "goal_$widgetId"

        // Opens the app; one request code per widget.
        private fun openApp(context: Context, widgetId: Int): PendingIntent {
            val intent = Intent(context, MainActivity::class.java).apply {
                action = Intent.ACTION_VIEW
                flags = Intent.FLAG_ACTIVITY_NEW_TASK or Intent.FLAG_ACTIVITY_SINGLE_TOP
            }
            return PendingIntent.getActivity(context, widgetId, intent,
                PendingIntent.FLAG_UPDATE_CURRENT or PendingIntent.FLAG_IMMUTABLE)
        }
    }

    override fun onUpdate(context: Context, manager: AppWidgetManager, appWidgetIds: IntArray) {
        for (id in appWidgetIds) update(context, manager, id)
    }

    override fun onDeleted(context: Context, appWidgetIds: IntArray) {
        val edit = prefs(context).edit()
        for (id in appWidgetIds) edit.remove(goalKey(id))
        edit.apply()
    }
}
