package com.duastella.app

import android.content.Context
import android.os.Handler
import android.os.Looper
import io.flutter.FlutterInjector
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.dart.DartExecutor
import io.flutter.plugin.common.MethodChannel

// Runs the Dart side of a widget button without opening the app: a headless
// FlutterEngine (with the app's plugins, so the database works) runs a
// top-level entry point of main.dart (`todayWidgetDone`) with the button's
// arguments. Dart pushes the new plan and goal progress on
// "calendaria/widgets" as the app does (`updateToday`, `updateProgress`),
// then calls `finished`, and the engine is destroyed.
object WidgetBackground {
    // A receiver's goAsync() must finish within ~10 s.
    private const val TIMEOUT_MS = 9_000L

    fun run(context: Context, entrypoint: String, args: List<String>, onDone: () -> Unit) {
        val app = context.applicationContext
        val engine = FlutterEngine(app)
        val main = Handler(Looper.getMainLooper())
        var finished = false
        val finish = Runnable {
            if (!finished) {
                finished = true
                engine.destroy()
                onDone()
            }
        }
        MethodChannel(engine.dartExecutor.binaryMessenger, "calendaria/widgets")
            .setMethodCallHandler { call, result ->
                when (call.method) {
                    "updateToday" -> {
                        val json = call.arguments as? String
                        if (json != null) TodayWidgetProvider.store(app, json)
                        result.success(null)
                    }
                    "updateProgress" -> {
                        val json = call.arguments as? String
                        if (json != null) ProgressWidgetProvider.store(app, json)
                        result.success(null)
                    }
                    "updateMonth" -> {
                        val json = call.arguments as? String
                        if (json != null) MonthWidgetProvider.store(app, json)
                        result.success(null)
                    }
                    "finished" -> {
                        result.success(null)
                        main.post(finish)
                    }
                    else -> result.notImplemented()
                }
            }
        main.postDelayed(finish, TIMEOUT_MS)
        engine.dartExecutor.executeDartEntrypoint(
            DartExecutor.DartEntrypoint(
                FlutterInjector.instance().flutterLoader().findAppBundlePath(),
                entrypoint),
            args)
    }
}
