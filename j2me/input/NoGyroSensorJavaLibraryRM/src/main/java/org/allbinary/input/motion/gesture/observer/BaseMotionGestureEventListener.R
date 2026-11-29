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

BaseMotionGestureEventListener.jclass <- JR.newClass("BaseMotionGestureEventListener", function() NULL, function() list(EventListenerInterface.jclass),
    list(), TRUE)
BaseMotionGestureEventListener.jclinitDone <- FALSE
BaseMotionGestureEventListener.jclinit <- function() {
    if (!BaseMotionGestureEventListener.jclinitDone) {
        BaseMotionGestureEventListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(BaseMotionGestureEventListener.jclass, "jm_onMotionGestureEvent_1")
JR.declareMethod(BaseMotionGestureEventListener.jclass, "jm_onScrolledMotionGestureEvent_1")



