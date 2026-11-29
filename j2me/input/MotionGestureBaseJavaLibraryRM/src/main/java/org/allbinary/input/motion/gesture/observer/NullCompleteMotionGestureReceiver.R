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
# package org.allbinary.input.motion.gesture.observer

NullCompleteMotionGestureReceiver.jclass <- JR.newClass("NullCompleteMotionGestureReceiver", function() JObject.jclass, function() list(CompleteMotionGestureListenerInterface.jclass),
    list(logUtil = NULL), FALSE)
NullCompleteMotionGestureReceiver.jclinitDone <- FALSE
NullCompleteMotionGestureReceiver.jclinit <- function() {
    if (!NullCompleteMotionGestureReceiver.jclinitDone) {
        NullCompleteMotionGestureReceiver.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NullCompleteMotionGestureReceiver.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

NullCompleteMotionGestureReceiver.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullCompleteMotionGestureReceiver.jfields(this)
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", "Null Gesture Reciever", this, JR.get(commonStrings, "CONSTRUCTOR"))
    invisible(this)
}
NullCompleteMotionGestureReceiver.jnew_0 <- function() { this <- JR.newObject(NullCompleteMotionGestureReceiver.jclass); NullCompleteMotionGestureReceiver.jinit_0(this); this }

NullCompleteMotionGestureReceiver.jvm_onMotionGestureCompleted_1 <- function(this, list) {
}
JR.defineMethod(NullCompleteMotionGestureReceiver.jclass, "jm_onMotionGestureCompleted_1", NullCompleteMotionGestureReceiver.jvm_onMotionGestureCompleted_1)



