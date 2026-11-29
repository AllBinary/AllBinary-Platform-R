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

ResolveCompleteMotionGestureListener.jclass <- JR.newClass("ResolveCompleteMotionGestureListener", function() JObject.jclass, function() list(CompleteMotionGestureListenerInterface.jclass),
    list(logUtil = NULL), FALSE)
ResolveCompleteMotionGestureListener.jclinitDone <- FALSE
ResolveCompleteMotionGestureListener.jclinit <- function() {
    if (!ResolveCompleteMotionGestureListener.jclinitDone) {
        ResolveCompleteMotionGestureListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ResolveCompleteMotionGestureListener.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

ResolveCompleteMotionGestureListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ResolveCompleteMotionGestureListener.jfields(this)
        commonStrings <- CommonStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", "MotionGesture to CompleteMotionGesture Reciever", this, JR.get(commonStrings, "CONSTRUCTOR"))
        JR.send(CompleteMotionGestureInputEventHandler.jm_getInstance_0(), "jm_addListener_1", GameKeyFromMotionGestureEventListener.jnew_0())
    invisible(this)
}
ResolveCompleteMotionGestureListener.jnew_0 <- function() { this <- JR.newObject(ResolveCompleteMotionGestureListener.jclass); ResolveCompleteMotionGestureListener.jinit_0(this); this }

ResolveCompleteMotionGestureListener.jvm_onMotionGestureCompleted_1 <- function(this, list) {
        configuration <- MotionGestureConfigurationFactory.jm_getInstance_0()
        commandActionsList <- JR.send(configuration, "jm_getAssociateCommandActionsList_0")
        size <- JR.send(commandActionsList, "jm_size_0")
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            association <- JR.aget(JR.get(commandActionsList, "objectArray"), index)
            if (JR.send(association, "jm_isMotionGestureArrayEquals_1", list) == TRUE) {
                completeMotionGestureInputEvent <- JR.send(association, "jm_getCommandAction_0")
                JR.send(CompleteMotionGestureInputEventHandler.jm_getInstance_0(), "jm_fireEvent_1", completeMotionGestureInputEvent)
                break
            }
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(ResolveCompleteMotionGestureListener.jclass, "jm_onMotionGestureCompleted_1", ResolveCompleteMotionGestureListener.jvm_onMotionGestureCompleted_1)



