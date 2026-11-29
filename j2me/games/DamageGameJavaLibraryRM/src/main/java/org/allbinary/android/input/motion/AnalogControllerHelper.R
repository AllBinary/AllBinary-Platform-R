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
# package org.allbinary.android.input.motion

AnalogControllerHelper.jclass <- JR.newClass("AnalogControllerHelper", function() JObject.jclass, function() list(),
    list(reduceTimeFactor = 0, SCALE_VALUE = 0, rightTimeElapsedHelper = NULL, leftTimeElapsedHelper = NULL, downTimeElapsedHelper = NULL, upTimeElapsedHelper = NULL), FALSE)
AnalogControllerHelper.jclinitDone <- FALSE
AnalogControllerHelper.jclinit <- function() {
    if (!AnalogControllerHelper.jclinitDone) {
        AnalogControllerHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AnalogControllerHelper.jfields <- function(this) {
    invisible(NULL)
    this$SCALE_VALUE <- JR.get(AnalogControllerConfigurationFactory.jm_getInstance_0(), "SCALE_VALUE")
    this$rightTimeElapsedHelper <- TimeDelayHelper.jnew_1(0)
    this$leftTimeElapsedHelper <- TimeDelayHelper.jnew_1(0)
    this$downTimeElapsedHelper <- TimeDelayHelper.jnew_1(0)
    this$upTimeElapsedHelper <- TimeDelayHelper.jnew_1(0)
    invisible(NULL)
}

AnalogControllerHelper.jinit_1 <- function(this, reduceTimeFactor) {
    JObject.jinit_0(this)
    AnalogControllerHelper.jfields(this)
        this$reduceTimeFactor <- reduceTimeFactor
    invisible(this)
}
AnalogControllerHelper.jnew_1 <- function(jp1) { this <- JR.newObject(AnalogControllerHelper.jclass); AnalogControllerHelper.jinit_1(this, jp1); this }

AnalogControllerHelper.jvm_right_2 <- function(this, collidableDestroyableDamageableLayer, xAnalogValue) {
        JR.set(this$rightTimeElapsedHelper, "delay", (JR.shr((JR.i32(this$SCALE_VALUE - xAnalogValue)), this$reduceTimeFactor)))
        if (JR.send(this$rightTimeElapsedHelper, "jm_isTimeTNT_0")) {
            JR.send(collidableDestroyableDamageableLayer, "jm_right_0")
        }
}
JR.defineMethod(AnalogControllerHelper.jclass, "jm_right_2", AnalogControllerHelper.jvm_right_2)

AnalogControllerHelper.jvm_left_2 <- function(this, collidableDestroyableDamageableLayer, xAnalogValue) {
        JR.set(this$leftTimeElapsedHelper, "delay", (JR.shr((JR.i32(this$SCALE_VALUE + xAnalogValue)), this$reduceTimeFactor)))
        if (JR.send(this$leftTimeElapsedHelper, "jm_isTimeTNT_0")) {
            JR.send(collidableDestroyableDamageableLayer, "jm_left_0")
        }
}
JR.defineMethod(AnalogControllerHelper.jclass, "jm_left_2", AnalogControllerHelper.jvm_left_2)

AnalogControllerHelper.jvm_up_2 <- function(this, collidableDestroyableDamageableLayer, xAnalogValue) {
        JR.set(this$upTimeElapsedHelper, "delay", (JR.shr((JR.i32(this$SCALE_VALUE - xAnalogValue)), this$reduceTimeFactor)))
        if (JR.send(this$upTimeElapsedHelper, "jm_isTimeTNT_0")) {
            JR.send(collidableDestroyableDamageableLayer, "jm_up_0")
        }
}
JR.defineMethod(AnalogControllerHelper.jclass, "jm_up_2", AnalogControllerHelper.jvm_up_2)

AnalogControllerHelper.jvm_down_2 <- function(this, collidableDestroyableDamageableLayer, xAnalogValue) {
        JR.set(this$downTimeElapsedHelper, "delay", (JR.shr((JR.i32(this$SCALE_VALUE + xAnalogValue)), this$reduceTimeFactor)))
        if (JR.send(this$downTimeElapsedHelper, "jm_isTimeTNT_0")) {
            JR.send(collidableDestroyableDamageableLayer, "jm_down_0")
        }
}
JR.defineMethod(AnalogControllerHelper.jclass, "jm_down_2", AnalogControllerHelper.jvm_down_2)



