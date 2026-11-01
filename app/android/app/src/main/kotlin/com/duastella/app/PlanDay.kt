package com.duastella.app

import java.text.SimpleDateFormat
import java.util.Calendar
import java.util.Locale

// The widgets' "today", as the app's TimeUtils.planDay/planMinute work it
// out: with usable hours that run past midnight (09:00–01:00), the time up
// to [nextDayUntil] (a clock minute, -1 when the hours end before midnight)
// still belongs to the day before, and counts from minute 1440 of it.
object PlanDay {
    // Today's plan day as `yyyy-MM-dd`, and now in minutes of that day.
    fun now(nextDayUntil: Int): Pair<String, Int> {
        val cal = Calendar.getInstance()
        var minute = cal.get(Calendar.HOUR_OF_DAY) * 60 + cal.get(Calendar.MINUTE)
        if (minute <= nextDayUntil) {
            cal.add(Calendar.DAY_OF_MONTH, -1)
            minute += 24 * 60
        }
        return Pair(SimpleDateFormat("yyyy-MM-dd", Locale.US).format(cal.time), minute)
    }
}
