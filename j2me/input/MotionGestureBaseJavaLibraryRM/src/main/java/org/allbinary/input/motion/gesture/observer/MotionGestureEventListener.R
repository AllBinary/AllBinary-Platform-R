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

MotionGestureEventListener.jclass <- JR.newClass("MotionGestureEventListener", function() NULL, function() list(BaseMotionGestureEventListener.jclass),
    list(), TRUE)
MotionGestureEventListener.jclinitDone <- FALSE
MotionGestureEventListener.jclinit <- function() {
    if (!MotionGestureEventListener.jclinitDone) {
        MotionGestureEventListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(MotionGestureEventListener.jclass, "jm_onPressedMotionGestureEvent_1")
JR.declareMethod(MotionGestureEventListener.jclass, "jm_onUpMotionGestureEvent_1")
JR.declareMethod(MotionGestureEventListener.jclass, "jm_onDownMotionGestureEvent_1")
JR.declareMethod(MotionGestureEventListener.jclass, "jm_onLeftMotionGestureEvent_1")
JR.declareMethod(MotionGestureEventListener.jclass, "jm_onRightMotionGestureEvent_1")
JR.declareMethod(MotionGestureEventListener.jclass, "jm_onDiagonalDownRightMotionGestureEvent_1")
JR.declareMethod(MotionGestureEventListener.jclass, "jm_onDiagonalDownLeftMotionGestureEvent_1")
JR.declareMethod(MotionGestureEventListener.jclass, "jm_onDiagonalUpRightMotionGestureEvent_1")
JR.declareMethod(MotionGestureEventListener.jclass, "jm_onDiagonalUpLeftMotionGestureEvent_1")
JR.declareMethod(MotionGestureEventListener.jclass, "jm_released_1")



