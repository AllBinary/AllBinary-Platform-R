#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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

BaseGameInputMotionEventProcessor.jclass <- JR.newClass("BaseGameInputMotionEventProcessor", function() MotionEventProcessor.jclass, function() list(),
    list(commonStrings = NULL, gameMotionGestureListener = NULL), FALSE)
BaseGameInputMotionEventProcessor.jclinitDone <- FALSE
BaseGameInputMotionEventProcessor.jclinit <- function() {
    if (!BaseGameInputMotionEventProcessor.jclinitDone) {
        BaseGameInputMotionEventProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BaseGameInputMotionEventProcessor.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

BaseGameInputMotionEventProcessor.jinit_0 <- function(this) {
    MotionEventProcessor.jinit_0(this)
    BaseGameInputMotionEventProcessor.jfields(this)
        this$gameMotionGestureListener <- GameMotionGestureListener.jnew_1(MotionGestureReceiveInterfaceFactory.jm_getInstance_0())
        JR.send(this, "jm_addListener_0")
    invisible(this)
}
BaseGameInputMotionEventProcessor.jnew_0 <- function() { this <- JR.newObject(BaseGameInputMotionEventProcessor.jclass); BaseGameInputMotionEventProcessor.jinit_0(this); this }

BaseGameInputMotionEventProcessor.jvm_process_1 <- function(this, motionEvent) {
}
JR.defineMethod(BaseGameInputMotionEventProcessor.jclass, "jm_process_1", BaseGameInputMotionEventProcessor.jvm_process_1)

BaseGameInputMotionEventProcessor.jvm_addListener_0 <- function(this) {
        motionGesturesHandler <- BasicMotionGesturesHandler.jm_getInstance_0()
        JR.send(motionGesturesHandler, "jm_addListenerInterface_1", this$gameMotionGestureListener)
}
JR.defineMethod(BaseGameInputMotionEventProcessor.jclass, "jm_addListener_0", BaseGameInputMotionEventProcessor.jvm_addListener_0)



