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

GameInputMotionEventProcessorFactory.jclass <- JR.newClass("GameInputMotionEventProcessorFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
GameInputMotionEventProcessorFactory.jclinitDone <- FALSE
GameInputMotionEventProcessorFactory.jclinit <- function() {
    if (!GameInputMotionEventProcessorFactory.jclinitDone) {
        GameInputMotionEventProcessorFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameInputMotionEventProcessorFactory.jfields <- function(this) {
    invisible(NULL)
}
GameInputMotionEventProcessorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameInputMotionEventProcessorFactory.jfields(this)
    invisible(this)
}
GameInputMotionEventProcessorFactory.jnew_0 <- function() { this <- JR.newObject(GameInputMotionEventProcessorFactory.jclass); GameInputMotionEventProcessorFactory.jinit_0(this); this }

GameInputMotionEventProcessorFactory.jm_getInstance_0 <- function() {
        SDK_VERSION <- JR.send(AndroidInfoFactory.jm_getInstance_0(), "jm_getVersion_0")
        if (SDK_VERSION <= 4) {
            return(GameInputMotionEventProcessorAPI1.jm_getInstance_0())
        } else {
            return(GameInputMotionEventProcessorAPI5.jm_getInstance_0())
        }
}



