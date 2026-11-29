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

MotionGestureReceiveInterfaceFactory.jclass <- JR.newClass("MotionGestureReceiveInterfaceFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
MotionGestureReceiveInterfaceFactory.jclinitDone <- FALSE
MotionGestureReceiveInterfaceFactory.jclinit <- function() {
    if (!MotionGestureReceiveInterfaceFactory.jclinitDone) {
        MotionGestureReceiveInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionGestureReceiveInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}
MotionGestureReceiveInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MotionGestureReceiveInterfaceFactory.jfields(this)
    invisible(this)
}
MotionGestureReceiveInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(MotionGestureReceiveInterfaceFactory.jclass); MotionGestureReceiveInterfaceFactory.jinit_0(this); this }

MotionGestureReceiveInterfaceFactory.jm_getInstance_0 <- function() {
        configuration <- MotionGestureConfigurationFactory.jm_getInstance_0()
        if (!JR.send(configuration, "jm_isExecutingActionsAllowed_0")) {
            return(NullCompleteMotionGestureReceiver.jnew_0())
        } else {
            return(ResolveCompleteMotionGestureListener.jnew_0())
        }
}



