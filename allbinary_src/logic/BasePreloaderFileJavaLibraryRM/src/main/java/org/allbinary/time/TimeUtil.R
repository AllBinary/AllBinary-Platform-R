#
# AllBinary Open License Version 1
# Copyright (c) 2011 AllBinary
# 
# By agreeing to this license you and any business entity you represent are
# legally bound to the AllBinary Open License Version 1 legal agreement.
# 
# You may obtain the AllBinary Open License Version 1 legal agreement from
# AllBinary or the root directory of AllBinary's AllBinary Platform repository.
# 
# Created By: Travis Berthelot
#  
# Generated Code Do Not Modify
# package org.allbinary.time

TimeUtil.jclass <- JR.newClass("TimeUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
TimeUtil.jcell_instance <- NULL
TimeUtil.jcell_calendar <- NULL
TimeUtil.jclinitDone <- FALSE
TimeUtil.jclinit <- function() {
    if (!TimeUtil.jclinitDone) {
        TimeUtil.jclinitDone <<- TRUE
        TimeUtil.jcell_instance <<- TimeUtil.jnew_0()
        TimeUtil.jcell_calendar <<- Calendar.jm_getInstance_0()
    }
    invisible(NULL)
}
TimeUtil.jstatic_instance <- function() { TimeUtil.jclinit(); TimeUtil.jcell_instance }
TimeUtil.jsetstatic_instance <- function(jvalue) { TimeUtil.jclinit(); TimeUtil.jcell_instance <<- jvalue; invisible(jvalue) }
TimeUtil.jstatic_calendar <- function() { TimeUtil.jclinit(); TimeUtil.jcell_calendar }
TimeUtil.jsetstatic_calendar <- function(jvalue) { TimeUtil.jclinit(); TimeUtil.jcell_calendar <<- jvalue; invisible(jvalue) }

TimeUtil.jfields <- function(this) {
    invisible(NULL)
}
TimeUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TimeUtil.jfields(this)
    invisible(this)
}
TimeUtil.jnew_0 <- function() { this <- JR.newObject(TimeUtil.jclass); TimeUtil.jinit_0(this); this }

TimeUtil.jm_getInstance_0 <- function() {
        return(TimeUtil.jstatic_instance())
}

TimeUtil.jvm_setCalendar_5 <- function(this, calendar, yearString, monthString, dayString, hourString) {
        year <- JR.send(yearString, "jm_intValue_0")
        month <- JR.send(monthString, "jm_intValue_0")
        day <- JR.send(dayString, "jm_intValue_0")
        hour <- JR.send(hourString, "jm_intValue_0")
        JR.send(calendar, "jm_set_5", year, month, day, hour, 0)
}
JR.defineMethod(TimeUtil.jclass, "jm_setCalendar_5", TimeUtil.jvm_setCalendar_5)

TimeUtil.jvm_setCalendarWithTime_7 <- function(this, calendar, yearString, monthString, dayString, hourString, minuteString, secondString) {
        year <- JR.send(yearString, "jm_intValue_0")
        month <- JR.send(monthString, "jm_intValue_0")
        day <- JR.send(dayString, "jm_intValue_0")
        hour <- JR.send(hourString, "jm_intValue_0")
        minute <- JR.send(minuteString, "jm_intValue_0")
        second <- JR.send(secondString, "jm_intValue_0")
        JR.send(calendar, "jm_set_6", year, month, day, hour, minute, second)
}
JR.defineMethod(TimeUtil.jclass, "jm_setCalendarWithTime_7", TimeUtil.jvm_setCalendarWithTime_7)

TimeUtil.jvm_setExpirationCalendar_7 <- function(this, calendar, yearsString, monthsString, daysString, hoursString, minutesString, secondsString) {
        year <- JR.i32(JR.send(calendar, "jm_get_1", Calendar.jstatic_YEAR()) + JR.send(yearsString, "jm_intValue_0"))
        month <- JR.i32(JR.send(calendar, "jm_get_1", Calendar.jstatic_MONTH()) + JR.send(monthsString, "jm_intValue_0"))
        day <- JR.i32(JR.send(calendar, "jm_get_1", Calendar.jstatic_DAY_OF_MONTH()) + JR.send(daysString, "jm_intValue_0"))
        hour <- JR.i32(JR.send(calendar, "jm_get_1", Calendar.jstatic_HOUR()) + JR.send(hoursString, "jm_intValue_0"))
        minute <- JR.i32(JR.send(calendar, "jm_get_1", Calendar.jstatic_MINUTE()) + JR.send(minutesString, "jm_intValue_0"))
        second <- JR.i32(JR.send(calendar, "jm_get_1", Calendar.jstatic_SECOND()) + JR.send(secondsString, "jm_intValue_0"))
        JR.send(calendar, "jm_set_6", year, month, day, hour, minute, second)
}
JR.defineMethod(TimeUtil.jclass, "jm_setExpirationCalendar_7", TimeUtil.jvm_setExpirationCalendar_7)

TimeUtil.jvm_getTotalTime_6 <- function(this, yearString, monthString, dayString, hourString, minuteString, secondString) {
        time <- JR.send(TimeUtil.jstatic_calendar(), "jm_getTimeInMillis_0")
        JR.send(this, "jm_setExpirationCalendar_7", TimeUtil.jstatic_calendar(), yearString, monthString, dayString, hourString, minuteString, secondString)
        timeDelta <- JR.send(TimeUtil.jstatic_calendar(), "jm_getTimeInMillis_0")
        return(JR.i64(timeDelta - time))
}
JR.defineMethod(TimeUtil.jclass, "jm_getTotalTime_6", TimeUtil.jvm_getTotalTime_6)



