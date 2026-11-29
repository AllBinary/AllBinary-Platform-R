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
# package org.allbinary.game.ag.layer.hud.basic.time

HudTimer.jclass <- JR.newClass("HudTimer", function() JObject.jclass, function() list(),
    list(startTime = 0, hundredthTime = 0, maxTime = 0, modifier = 0, hundrethsString = NULL, totalDigits = 0, primitiveLongUtil = NULL, MAX = NULL, gameTickTimeDelayHelper = NULL), FALSE)
HudTimer.jclinitDone <- FALSE
HudTimer.jclinit <- function() {
    if (!HudTimer.jclinitDone) {
        HudTimer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HudTimer.jfields <- function(this) {
    this$startTime <- (JR.i32(-1))
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$hundrethsString <- JR.get(PrimitiveLongSingleton.jm_getInstance_0(), "ZERO")
    this$totalDigits <- 1
    invisible(NULL)
    this$MAX <- JR.arrayOf(numeric(0), utf8ToInt("L"), utf8ToInt("O"), utf8ToInt("L"))
    this$gameTickTimeDelayHelper <- GameTickTimeDelayHelperFactory.jm_getInstance_0()
    invisible(NULL)
}

HudTimer.jinit_1 <- function(this, maxTime) {
    JObject.jinit_0(this)
    HudTimer.jfields(this)
        this$primitiveLongUtil <- PrimitiveLongUtil.jm_createPowerOfTen_1(maxTime)
        this$maxTime <- maxTime
    invisible(this)
}
HudTimer.jnew_1 <- function(jp1) { this <- JR.newObject(HudTimer.jclass); HudTimer.jinit_1(this, jp1); this }

HudTimer.jvm_start_0 <- function(this) {
        this$hundredthTime <- 0
        this$startTime <- JR.get(this$gameTickTimeDelayHelper, "startTime")
}
JR.defineMethod(HudTimer.jclass, "jm_start_0", HudTimer.jvm_start_0)

HudTimer.jvm_get_0 <- function(this) {
        return(this$hundredthTime)
}
JR.defineMethod(HudTimer.jclass, "jm_get_0", HudTimer.jvm_get_0)

HudTimer.jvm_update_0 <- function(this) {
        lastLowerTime <- this$hundredthTime
        currentTime <- (JR.i64((JR.i64(this$modifier + JR.get(this$gameTickTimeDelayHelper, "startTime"))) - this$startTime))
        if (currentTime < 0) {
            currentTime <- 0
        }
        this$hundredthTime <- JR.ldiv(currentTime, 100)
        if (this$hundredthTime >= this$maxTime) {
            if (this$startTime > 0) {
                this$hundrethsString <- this$MAX
            }
        } else if (lastLowerTime != this$hundredthTime) {
            this$hundrethsString <- JR.send(this$primitiveLongUtil, "jm_getCharArray_1", JR.i32(this$hundredthTime))
            this$totalDigits <- JR.send(this$primitiveLongUtil, "jm_getCurrentTotalDigits_0")
        }
}
JR.defineMethod(HudTimer.jclass, "jm_update_0", HudTimer.jvm_update_0)

HudTimer.jvm_reduce_1 <- function(this, value) {
        this$modifier <- JR.i64(this$modifier - (value))
}
JR.defineMethod(HudTimer.jclass, "jm_reduce_1", HudTimer.jvm_reduce_1)

HudTimer.jvm_add_1 <- function(this, value) {
        this$modifier <- JR.i64(this$modifier + (value))
}
JR.defineMethod(HudTimer.jclass, "jm_add_1", HudTimer.jvm_add_1)

HudTimer.jvm_getTimeChars_0 <- function(this) {
        return(this$hundrethsString)
}
JR.defineMethod(HudTimer.jclass, "jm_getTimeChars_0", HudTimer.jvm_getTimeChars_0)

HudTimer.jvm_getCurrentTotalDigits_0 <- function(this) {
        return(this$totalDigits)
}
JR.defineMethod(HudTimer.jclass, "jm_getCurrentTotalDigits_0", HudTimer.jvm_getCurrentTotalDigits_0)



