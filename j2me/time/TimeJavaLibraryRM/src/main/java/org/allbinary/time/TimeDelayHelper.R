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

TimeDelayHelper.jclass <- JR.newClass("TimeDelayHelper", function() JObject.jclass, function() list(),
    list(startTime = 0, elapsedTimeAtPause = 0, delay = 0), FALSE)
TimeDelayHelper.jclinitDone <- FALSE
TimeDelayHelper.jclinit <- function() {
    if (!TimeDelayHelper.jclinitDone) {
        TimeDelayHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TimeDelayHelper.jfields <- function(this) {
    this$startTime <- (JR.i32(-1))
    this$elapsedTimeAtPause <- Long.jstatic_MIN_VALUE()
    invisible(NULL)
    invisible(NULL)
}

TimeDelayHelper.jinit_1 <- function(this, delay) {
    JObject.jinit_0(this)
    TimeDelayHelper.jfields(this)
        this$delay <- delay
        JR.send(this, "jm_setStartTimeTNT_0")
    invisible(this)
}
TimeDelayHelper.jnew_1 <- function(jp1) { this <- JR.newObject(TimeDelayHelper.jclass); TimeDelayHelper.jinit_1(this, jp1); this }

TimeDelayHelper.jvm_isTimeTNT_0 <- function(this) {
        currentTime <- System.jm_currentTimeMillis_0()
        if (JR.i64(currentTime - this$startTime) > this$delay) {
            this$startTime <- currentTime
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_isTimeTNT_0", TimeDelayHelper.jvm_isTimeTNT_0)

TimeDelayHelper.jvm_isTimeSinceTNT_1 <- function(this, delay) {
        currentTime <- System.jm_currentTimeMillis_0()
        if (JR.i64(currentTime - this$startTime) > delay) {
            this$startTime <- currentTime
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_isTimeSinceTNT_1", TimeDelayHelper.jvm_isTimeSinceTNT_1)

TimeDelayHelper.jvm_isTime_1 <- function(this, currentTime) {
        if (JR.i64(currentTime - this$startTime) > this$delay) {
            this$startTime <- currentTime
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_isTime_1", TimeDelayHelper.jvm_isTime_1)

TimeDelayHelper.jvm_isTimeWithoutReset_1 <- function(this, currentTime) {
        if (JR.i64(currentTime - this$startTime) > this$delay) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_isTimeWithoutReset_1", TimeDelayHelper.jvm_isTimeWithoutReset_1)

TimeDelayHelper.jvm_isTimeSince_2 <- function(this, delay, currentTime) {
        if (JR.i64(currentTime - this$startTime) > this$delay) {
            this$startTime <- currentTime
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_isTimeSince_2", TimeDelayHelper.jvm_isTimeSince_2)

TimeDelayHelper.jvm_getElapsedTNT_0 <- function(this) {
        return(JR.i64(System.jm_currentTimeMillis_0() - this$startTime))
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_getElapsedTNT_0", TimeDelayHelper.jvm_getElapsedTNT_0)

TimeDelayHelper.jvm_getElapsed_1 <- function(this, currentTime) {
        return(JR.i64(currentTime - this$startTime))
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_getElapsed_1", TimeDelayHelper.jvm_getElapsed_1)

TimeDelayHelper.jvm_isElapsed_2 <- function(this, currentTime, time) {
        if (JR.send(this, "jm_getElapsed_1", currentTime) > time) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_isElapsed_2", TimeDelayHelper.jvm_isElapsed_2)

TimeDelayHelper.jvm_isElapsedTNT_1 <- function(this, time) {
        if (JR.send(this, "jm_getElapsedTNT_0") > time) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_isElapsedTNT_1", TimeDelayHelper.jvm_isElapsedTNT_1)

TimeDelayHelper.jvm_setStartTime_1 <- function(this, startTime) {
        this$startTime <- startTime
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_setStartTime_1", TimeDelayHelper.jvm_setStartTime_1)

TimeDelayHelper.jvm_getStartTime_0 <- function(this) {
        return(this$startTime)
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_getStartTime_0", TimeDelayHelper.jvm_getStartTime_0)

TimeDelayHelper.jvm_setStartTimeTNT_0 <- function(this) {
        this$startTime <- System.jm_currentTimeMillis_0()
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_setStartTimeTNT_0", TimeDelayHelper.jvm_setStartTimeTNT_0)

TimeDelayHelper.jvm_pause_0 <- function(this) {
        this$elapsedTimeAtPause <- JR.send(this, "jm_getElapsedTNT_0")
        this$startTime <- Long.jstatic_MAX_VALUE()
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_pause_0", TimeDelayHelper.jvm_pause_0)

TimeDelayHelper.jvm_resume_0 <- function(this) {
        if (this$elapsedTimeAtPause != Long.jstatic_MIN_VALUE()) {
            this$startTime <- JR.i64(System.jm_currentTimeMillis_0() + this$elapsedTimeAtPause)
            this$elapsedTimeAtPause <- Long.jstatic_MIN_VALUE()
            JR.send(this, "jm_setStartTimeTNT_0")
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_resume_0", TimeDelayHelper.jvm_resume_0)

TimeDelayHelper.jvm_toStringAt_1 <- function(this, currentTime) {
        elapsed <- JR.send(this, "jm_getElapsed_1", currentTime)
        if (elapsed > 0) {
            commonLabels <- CommonLabels.jm_getInstance_0()
            elapsedAsString <- JR.str(elapsed)
            return(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(commonLabels, "START")), "jm_appendlong_1", this$startTime), "jm_append_1", JR.get(commonLabels, "CURRENT")), "jm_appendlong_1", currentTime), "jm_append_1", JR.get(commonLabels, "ELAPSED")), "jm_append_1", elapsedAsString)))
        } else {
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_toStringAt_1", TimeDelayHelper.jvm_toStringAt_1)

TimeDelayHelper.jvm_toString_0 <- function(this) {
        currentTime <- System.jm_currentTimeMillis_0()
        elapsed <- JR.send(this, "jm_getElapsed_1", currentTime)
        if (elapsed > 0) {
            commonLabels <- CommonLabels.jm_getInstance_0()
            elapsedAsString <- JR.str(elapsed)
            return(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(commonLabels, "START")), "jm_appendlong_1", this$startTime), "jm_append_1", JR.get(commonLabels, "CURRENT")), "jm_appendlong_1", currentTime), "jm_append_1", JR.get(commonLabels, "ELAPSED")), "jm_append_1", elapsedAsString)))
        } else {
            return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        }
}
JR.defineMethod(TimeDelayHelper.jclass, "jm_toString_0", TimeDelayHelper.jvm_toString_0)



