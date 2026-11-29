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
# package org.allbinary.canvas

BaseGameStatistics.jclass <- JR.newClass("BaseGameStatistics", function() JObject.jclass, function() list(),
    list(timeDelayHelper = NULL, updateDelayHelper = NULL, totalRefreshes = 0, totalFrames = 0, gameTickTimeDelayHelper = NULL, DEFAULT_SCALE_FACTOR = 0, NOT = NULL, EMPTY_STRING = NULL, STRING_ARRAY = NULL, SPACE_CHAR = 0, PLUS_CHAR = 0, X_CHAR = 0, CHAR_ARRAY = NULL, primitiveLongSingleton = NULL), FALSE)
BaseGameStatistics.jclinitDone <- FALSE
BaseGameStatistics.jclinit <- function() {
    if (!BaseGameStatistics.jclinitDone) {
        BaseGameStatistics.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseGameStatistics.jfields <- function(this) {
    this$timeDelayHelper <- TimeDelayHelper.jnew_1(Integer.jstatic_MAX_VALUE())
    this$updateDelayHelper <- TimeDelayHelper.jnew_1(2000)
    invisible(NULL)
    invisible(NULL)
    this$gameTickTimeDelayHelper <- GameTickTimeDelayHelperFactory.jm_getInstance_0()
    this$DEFAULT_SCALE_FACTOR <- JR.get(ScaleFactorFactory.jm_getInstance_0(), "DEFAULT_SCALE_FACTOR")
    this$NOT <- "Not enough Time to Calculate"
    this$EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$STRING_ARRAY <- JR.arrayOf(list(), " Total Time: ", this$EMPTY_STRING, " Total Frames: ", this$EMPTY_STRING, " Frames/10 Sec: ", this$EMPTY_STRING, " Total Paints: ", this$EMPTY_STRING, " Paints/10 Sec: ", this$EMPTY_STRING)
    this$SPACE_CHAR <- 32
    this$PLUS_CHAR <- utf8ToInt("+")
    this$X_CHAR <- utf8ToInt("X")
    this$CHAR_ARRAY <- JR.arrayOf(list(), JR.arrayOf(numeric(0), utf8ToInt("F"), utf8ToInt("r"), utf8ToInt("a"), utf8ToInt("m"), utf8ToInt("e"), utf8ToInt("s"), utf8ToInt("/"), utf8ToInt("1"), utf8ToInt("0"), 32, utf8ToInt("S"), utf8ToInt("e"), utf8ToInt("c"), utf8ToInt(":")), JR.arrayOf(numeric(0), utf8ToInt("X"), utf8ToInt("X")), JR.arrayOf(numeric(0), utf8ToInt("P"), utf8ToInt("a"), utf8ToInt("i"), utf8ToInt("n"), utf8ToInt("t"), utf8ToInt("s"), utf8ToInt("/"), utf8ToInt("1"), utf8ToInt("0"), 32, utf8ToInt("S"), utf8ToInt("e"), utf8ToInt("c"), utf8ToInt(":")), JR.arrayOf(numeric(0), utf8ToInt("X"), utf8ToInt("X")))
    this$primitiveLongSingleton <- PrimitiveLongSingleton.jm_getInstance_0()
    invisible(NULL)
}

BaseGameStatistics.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BaseGameStatistics.jfields(this)
    invisible(this)
}
BaseGameStatistics.jnew_0 <- function() { this <- JR.newObject(BaseGameStatistics.jclass); BaseGameStatistics.jinit_0(this); this }

BaseGameStatistics.jvm_init_0 <- function(this) {
        JR.send(this$timeDelayHelper, "jm_setStartTimeTNT_0")
        this$totalRefreshes <- 0
        this$totalFrames <- 0
}
JR.defineMethod(BaseGameStatistics.jclass, "jm_init_0", BaseGameStatistics.jvm_init_0)

BaseGameStatistics.jvm_add_1 <- function(this, string) {
}
JR.defineMethod(BaseGameStatistics.jclass, "jm_add_1", BaseGameStatistics.jvm_add_1)

BaseGameStatistics.jvm_process_0 <- function(this) {
}
JR.defineMethod(BaseGameStatistics.jclass, "jm_process_0", BaseGameStatistics.jvm_process_0)

BaseGameStatistics.jvm_nextFrame_0 <- function(this) {
        this$totalFrames <- JR.i64(this$totalFrames + 1)
}
JR.defineMethod(BaseGameStatistics.jclass, "jm_nextFrame_0", BaseGameStatistics.jvm_nextFrame_0)

BaseGameStatistics.jvm_nextRefresh_0 <- function(this) {
        this$totalRefreshes <- JR.i64(this$totalRefreshes + 1)
}
JR.defineMethod(BaseGameStatistics.jclass, "jm_nextRefresh_0", BaseGameStatistics.jvm_nextRefresh_0)

BaseGameStatistics.jvm_getRefreshRate_0 <- function(this) {
        elapsed <- JR.send(this$timeDelayHelper, "jm_getElapsed_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))
        if (elapsed > 1) {
            time <- JR.i16(JR.i32((JR.ldiv(this$totalRefreshes, (JR.lshr(elapsed, this$DEFAULT_SCALE_FACTOR))))))
            return(time)
        } else {
            return(0)
        }
}
JR.defineMethod(BaseGameStatistics.jclass, "jm_getRefreshRate_0", BaseGameStatistics.jvm_getRefreshRate_0)

BaseGameStatistics.jvm_getTimeDelayHelper_0 <- function(this) {
        return(this$timeDelayHelper)
}
JR.defineMethod(BaseGameStatistics.jclass, "jm_getTimeDelayHelper_0", BaseGameStatistics.jvm_getTimeDelayHelper_0)

BaseGameStatistics.jvm_to2DCharArray_0 <- function(this) {
        totalTime <- JR.send(this$timeDelayHelper, "jm_getElapsed_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))
        totalTime <- (JR.lshr(totalTime, this$DEFAULT_SCALE_FACTOR))
        if (totalTime > 0 && JR.send(this$updateDelayHelper, "jm_isTime_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))) {
            framesPerSec <- JR.i32((JR.ldiv(this$totalFrames, totalTime)))
            if (framesPerSec < 10) {
                JR.aset(JR.aget(this$CHAR_ARRAY, 1), 0, this$SPACE_CHAR)
                JR.aset(JR.aget(this$CHAR_ARRAY, 1), 1, JR.aget(JR.get(this$primitiveLongSingleton, "NUMBER_CHAR_ARRAY"), framesPerSec))
            } else if (framesPerSec < 100) {
                tens <- JR.idiv(framesPerSec, 10)
                removeTens <- JR.imul(tens, 10)
                JR.aset(JR.aget(this$CHAR_ARRAY, 1), 0, JR.aget(JR.get(this$primitiveLongSingleton, "NUMBER_CHAR_ARRAY"), tens))
                JR.aset(JR.aget(this$CHAR_ARRAY, 1), 1, JR.aget(JR.get(this$primitiveLongSingleton, "NUMBER_CHAR_ARRAY"), JR.i32(framesPerSec - removeTens)))
            } else {
                JR.aset(JR.aget(this$CHAR_ARRAY, 1), 0, this$PLUS_CHAR)
                JR.aset(JR.aget(this$CHAR_ARRAY, 1), 1, this$PLUS_CHAR)
            }
            refreshesPerSec <- JR.i32((JR.ldiv(this$totalRefreshes, totalTime)))
            if (refreshesPerSec < 10) {
                JR.aset(JR.aget(this$CHAR_ARRAY, 3), 0, this$X_CHAR)
                JR.aset(JR.aget(this$CHAR_ARRAY, 3), 1, JR.aget(JR.get(this$primitiveLongSingleton, "NUMBER_CHAR_ARRAY"), refreshesPerSec))
            } else if (refreshesPerSec < 100) {
                tens <- JR.idiv(refreshesPerSec, 10)
                removeTens <- JR.imul(tens, 10)
                JR.aset(JR.aget(this$CHAR_ARRAY, 3), 0, JR.aget(JR.get(this$primitiveLongSingleton, "NUMBER_CHAR_ARRAY"), JR.idiv(refreshesPerSec, 10)))
                JR.aset(JR.aget(this$CHAR_ARRAY, 3), 1, JR.aget(JR.get(this$primitiveLongSingleton, "NUMBER_CHAR_ARRAY"), JR.i32(refreshesPerSec - removeTens)))
            } else {
                JR.aset(JR.aget(this$CHAR_ARRAY, 3), 0, this$PLUS_CHAR)
                JR.aset(JR.aget(this$CHAR_ARRAY, 3), 1, this$PLUS_CHAR)
            }
        }
        return(this$CHAR_ARRAY)
}
JR.defineMethod(BaseGameStatistics.jclass, "jm_to2DCharArray_0", BaseGameStatistics.jvm_to2DCharArray_0)

BaseGameStatistics.jvm_toStringArray_0 <- function(this) {
        totalTime <- JR.send(this$timeDelayHelper, "jm_getElapsed_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))
        totalTime <- (JR.ldiv(totalTime, 10000))
        if (totalTime > 0) {
            JR.aset(this$STRING_ARRAY, 1, JR.str(totalTime))
            JR.aset(this$STRING_ARRAY, 3, JR.str(this$totalFrames))
            JR.aset(this$STRING_ARRAY, 5, JR.str(JR.ldiv(this$totalFrames, totalTime)))
            JR.aset(this$STRING_ARRAY, 7, JR.str(this$totalRefreshes))
            JR.aset(this$STRING_ARRAY, 9, JR.str(JR.ldiv(this$totalRefreshes, totalTime)))
        } else {
            string <- this$EMPTY_STRING
            JR.aset(this$STRING_ARRAY, 1, string)
            JR.aset(this$STRING_ARRAY, 3, string)
            JR.aset(this$STRING_ARRAY, 5, string)
            JR.aset(this$STRING_ARRAY, 7, string)
            JR.aset(this$STRING_ARRAY, 9, string)
        }
        return(this$STRING_ARRAY)
}
JR.defineMethod(BaseGameStatistics.jclass, "jm_toStringArray_0", BaseGameStatistics.jvm_toStringArray_0)

BaseGameStatistics.jvm_toStringAt_1 <- function(this, totalTime) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.aget(this$STRING_ARRAY, 0))
        JR.send(stringBuffer, "jm_appendlong_1", totalTime)
        JR.send(stringBuffer, "jm_append_1", JR.aget(this$STRING_ARRAY, 2))
        JR.send(stringBuffer, "jm_appendlong_1", this$totalFrames)
        JR.send(stringBuffer, "jm_append_1", JR.aget(this$STRING_ARRAY, 4))
        JR.send(stringBuffer, "jm_appendlong_1", JR.ldiv(this$totalFrames, totalTime))
        if (this$totalRefreshes > 0) {
            JR.send(stringBuffer, "jm_append_1", JR.aget(this$STRING_ARRAY, 6))
            JR.send(stringBuffer, "jm_appendlong_1", this$totalRefreshes)
            JR.send(stringBuffer, "jm_append_1", JR.aget(this$STRING_ARRAY, 8))
            JR.send(stringBuffer, "jm_appendlong_1", JR.ldiv(this$totalRefreshes, totalTime))
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BaseGameStatistics.jclass, "jm_toStringAt_1", BaseGameStatistics.jvm_toStringAt_1)

BaseGameStatistics.jvm_toString_0 <- function(this) {
        totalTime <- JR.send(this$timeDelayHelper, "jm_getElapsed_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))
        totalTime <- (JR.ldiv(totalTime, 1000))
        if (totalTime > 0) {
            return(JR.send(this, "jm_toStringAt_1", totalTime))
        } else {
            return(this$NOT)
        }
}
JR.defineMethod(BaseGameStatistics.jclass, "jm_toString_0", BaseGameStatistics.jvm_toString_0)



