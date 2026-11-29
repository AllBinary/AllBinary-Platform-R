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

AndroidGameStatistics.jclass <- JR.newClass("AndroidGameStatistics", function() BaseGameStatistics.jclass, function() list(),
    list(view = NULL, totalOnDraws = 0, ANDROID_STRING_ARRAY = NULL, TOTAL_ONDRAWS = NULL, ONDRAWS_RATE = NULL), FALSE)
AndroidGameStatistics.jclinitDone <- FALSE
AndroidGameStatistics.jclinit <- function() {
    if (!AndroidGameStatistics.jclinitDone) {
        AndroidGameStatistics.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidGameStatistics.jfields <- function(this) {
    this$view <- BaseViewWrapper.jstatic_NULL_VIEW_WRAPPER()
    invisible(NULL)
    this$ANDROID_STRING_ARRAY <- JR.newArray(NULL, 14)
    this$TOTAL_ONDRAWS <- " Total onDraws: "
    this$ONDRAWS_RATE <- " onDraws(/10) Sec: "
    invisible(NULL)
}

AndroidGameStatistics.jinit_0 <- function(this) {
    BaseGameStatistics.jinit_0(this)
    AndroidGameStatistics.jfields(this)
        stringUtil <- StringUtil.jm_getInstance_0()
        {
            index <- 0
            while (index < JR.alength(this$ANDROID_STRING_ARRAY)) {
            JR.aset(this$ANDROID_STRING_ARRAY, index, JR.get(stringUtil, "EMPTY_STRING"))
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
AndroidGameStatistics.jnew_0 <- function() { this <- JR.newObject(AndroidGameStatistics.jclass); AndroidGameStatistics.jinit_0(this); this }

AndroidGameStatistics.jvm_initView_1 <- function(this, view) {
        JR.sendSuper(AndroidGameStatistics.jclass, this, "jm_init_0")
        this$view <- ViewWrapper.jnew_1(view)
        this$totalOnDraws <- 0
}
JR.defineMethod(AndroidGameStatistics.jclass, "jm_initView_1", AndroidGameStatistics.jvm_initView_1)

AndroidGameStatistics.jvm_process_0 <- function(this) {
        JR.send(this$view, "jm_postInvalidate_0")
}
JR.defineMethod(AndroidGameStatistics.jclass, "jm_process_0", AndroidGameStatistics.jvm_process_0)

AndroidGameStatistics.jvm_nextOnDraw_0 <- function(this) {
        this$totalOnDraws <- JR.i64(this$totalOnDraws + 1)
}
JR.defineMethod(AndroidGameStatistics.jclass, "jm_nextOnDraw_0", AndroidGameStatistics.jvm_nextOnDraw_0)

AndroidGameStatistics.jvm_toStringArray_0 <- function(this) {
        stringArray <- JR.sendSuper(AndroidGameStatistics.jclass, this, "jm_toStringArray_0")
        {
            index <- 0
            while (index < JR.alength(stringArray)) {
            JR.aset(this$ANDROID_STRING_ARRAY, index, JR.aget(stringArray, index))
                index <- JR.i32(index + 1)
            }
        }
        totalTime <- JR.send(JR.send(this, "jm_getTimeDelayHelper_0"), "jm_getElapsed_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))
        totalTime <- (JR.ldiv(totalTime, 10000))
        JR.aset(this$ANDROID_STRING_ARRAY, 10, this$TOTAL_ONDRAWS)
        JR.aset(this$ANDROID_STRING_ARRAY, 11, JR.str(this$totalOnDraws))
        JR.aset(this$ANDROID_STRING_ARRAY, 12, this$ONDRAWS_RATE)
        JR.aset(this$ANDROID_STRING_ARRAY, 13, JR.str(JR.ldiv(this$totalOnDraws, totalTime)))
        return(this$ANDROID_STRING_ARRAY)
}
JR.defineMethod(AndroidGameStatistics.jclass, "jm_toStringArray_0", AndroidGameStatistics.jvm_toStringArray_0)

AndroidGameStatistics.jvm_toString_0 <- function(this) {
        totalTime <- JR.send(JR.send(this, "jm_getTimeDelayHelper_0"), "jm_getElapsed_1", JR.get(this$gameTickTimeDelayHelper, "startTime"))
        totalTime <- (JR.ldiv(totalTime, 1000))
        if (totalTime > 0) {
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", JR.sendSuper(AndroidGameStatistics.jclass, this, "jm_toStringAt_1", totalTime))
            if (this$totalOnDraws > 0) {
                JR.send(stringBuffer, "jm_append_1", this$TOTAL_ONDRAWS)
                JR.send(stringBuffer, "jm_append_1", JR.str(this$totalOnDraws))
                JR.send(stringBuffer, "jm_append_1", this$ONDRAWS_RATE)
                drawsOverTime <- JR.str(JR.ldiv(this$totalOnDraws, totalTime))
                JR.send(stringBuffer, "jm_append_1", drawsOverTime)
            }
            return(JR.toString(stringBuffer))
        } else {
            return(this$NOT)
        }
}
JR.defineMethod(AndroidGameStatistics.jclass, "jm_toString_0", AndroidGameStatistics.jvm_toString_0)



