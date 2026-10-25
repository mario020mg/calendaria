package com.duastella.app

import android.app.Activity
import android.appwidget.AppWidgetManager
import android.content.Intent
import android.os.Bundle
import android.widget.ArrayAdapter
import android.widget.ListView
import android.widget.TextView

// The Progress widget's goal picker (`android:configure` in
// xml/progress_widget_info.xml): lists the goals the app last sent
// (`ProgressWidgetProvider.data`) and stores the one tapped for this
// appWidgetId. Without Premium (or before the app ever ran) there is nothing
// to pick: the widget is added and shows its Premium note.
class ProgressWidgetConfigureActivity : Activity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        // Backing out cancels adding the widget.
        setResult(RESULT_CANCELED)
        val widgetId = intent?.extras?.getInt(
            AppWidgetManager.EXTRA_APPWIDGET_ID, AppWidgetManager.INVALID_APPWIDGET_ID)
            ?: AppWidgetManager.INVALID_APPWIDGET_ID
        if (widgetId == AppWidgetManager.INVALID_APPWIDGET_ID) {
            finish()
            return
        }

        val data = ProgressWidgetProvider.data(this)
        if (data == null || !data.optBoolean("premium", false)) {
            done(widgetId)
            return
        }

        val ids = ArrayList<Int>()
        val labels = ArrayList<String>()
        val goals = data.optJSONArray("goals")
        if (goals != null) {
            for (i in 0 until goals.length()) {
                val g = goals.getJSONObject(i)
                ids.add(g.optInt("id"))
                labels.add("${g.optString("name")} · " +
                    getString(R.string.progress_widget_pct, g.optInt("pct")))
            }
        }

        setTitle(R.string.progress_widget_pick)
        if (ids.isEmpty()) {
            val pad = (16 * resources.displayMetrics.density).toInt()
            setContentView(TextView(this).apply {
                setText(R.string.progress_widget_no_goals)
                setPadding(pad, pad, pad, pad)
            })
            return
        }
        setContentView(ListView(this).apply {
            adapter = ArrayAdapter(this@ProgressWidgetConfigureActivity,
                android.R.layout.simple_list_item_1, labels)
            setOnItemClickListener { _, _, position, _ ->
                ProgressWidgetProvider.setGoal(
                    this@ProgressWidgetConfigureActivity, widgetId, ids[position])
                done(widgetId)
            }
        })
    }

    // Draws the widget and confirms it to the launcher.
    private fun done(widgetId: Int) {
        ProgressWidgetProvider.update(this, AppWidgetManager.getInstance(this), widgetId)
        setResult(RESULT_OK,
            Intent().putExtra(AppWidgetManager.EXTRA_APPWIDGET_ID, widgetId))
        finish()
    }
}
