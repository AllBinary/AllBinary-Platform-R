# Generated Code Do Not Modify
# package org.allbinary.time

TimeTypeUtil.jclass <- JR.newClass("TimeTypeUtil", function() JObject.jclass, function() list(),
    list(NIGHT = NULL, DAY = NULL), FALSE)
TimeTypeUtil.jcell_instance <- NULL
TimeTypeUtil.jclinitDone <- FALSE
TimeTypeUtil.jclinit <- function() {
    if (!TimeTypeUtil.jclinitDone) {
        TimeTypeUtil.jclinitDone <<- TRUE
        TimeTypeUtil.jcell_instance <<- TimeTypeUtil.jnew_0()
    }
    invisible(NULL)
}
TimeTypeUtil.jstatic_instance <- function() { TimeTypeUtil.jclinit(); TimeTypeUtil.jcell_instance }
TimeTypeUtil.jsetstatic_instance <- function(jvalue) { TimeTypeUtil.jclinit(); TimeTypeUtil.jcell_instance <<- jvalue; invisible(jvalue) }

TimeTypeUtil.jfields <- function(this) {
    this$NIGHT <- "Night"
    this$DAY <- "Day"
    invisible(NULL)
}
TimeTypeUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TimeTypeUtil.jfields(this)
    invisible(this)
}
TimeTypeUtil.jnew_0 <- function() { this <- JR.newObject(TimeTypeUtil.jclass); TimeTypeUtil.jinit_0(this); this }

TimeTypeUtil.jm_getInstance_0 <- function() {
        return(TimeTypeUtil.jstatic_instance())
}

TimeTypeUtil.jvm_isNight_0 <- function(this) {
        hoursOfDay <- JR.send(this, "jm_getHourOfDay_0")
        return(hoursOfDay < 6 || hoursOfDay > 18)
}
JR.defineMethod(TimeTypeUtil.jclass, "jm_isNight_0", TimeTypeUtil.jvm_isNight_0)

TimeTypeUtil.jvm_getHourOfDay_0 <- function(this) {
        calendar <- Calendar.jm_getInstance_0()
        return(JR.send(calendar, "jm_get_1", Calendar.jstatic_HOUR_OF_DAY()))
}
JR.defineMethod(TimeTypeUtil.jclass, "jm_getHourOfDay_0", TimeTypeUtil.jvm_getHourOfDay_0)

TimeTypeUtil.jvm_getNightOrDay_0 <- function(this) {
        return((if (JR.send(this, "jm_isNight_0")) this$NIGHT else this$DAY))
}
JR.defineMethod(TimeTypeUtil.jclass, "jm_getNightOrDay_0", TimeTypeUtil.jvm_getNightOrDay_0)

TimeTypeUtil.jvm_getHourOfDay_1 <- function(this, timeInMillis) {
        calendar <- Calendar.jm_getInstance_0()
        JR.send(calendar, "jm_setTimeInMillis_1", timeInMillis)
        return(JR.send(calendar, "jm_get_1", Calendar.jstatic_HOUR_OF_DAY()))
}
JR.defineMethod(TimeTypeUtil.jclass, "jm_getHourOfDay_1", TimeTypeUtil.jvm_getHourOfDay_1)

TimeTypeUtil.jvm_isNight_1 <- function(this, timeInMillis) {
        hoursOfDay <- JR.send(this, "jm_getHourOfDay_1", timeInMillis)
        return(hoursOfDay < 6 || hoursOfDay > 18)
}
JR.defineMethod(TimeTypeUtil.jclass, "jm_isNight_1", TimeTypeUtil.jvm_isNight_1)

TimeTypeUtil.jvm_getNightOrDay_1 <- function(this, timeInMillis) {
        return((if (JR.send(this, "jm_isNight_1", timeInMillis)) this$NIGHT else this$DAY))
}
JR.defineMethod(TimeTypeUtil.jclass, "jm_getNightOrDay_1", TimeTypeUtil.jvm_getNightOrDay_1)



