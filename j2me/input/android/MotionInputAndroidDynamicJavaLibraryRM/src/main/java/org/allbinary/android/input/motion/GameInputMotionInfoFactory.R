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

GameInputMotionInfoFactory.jclass <- JR.newClass("GameInputMotionInfoFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
GameInputMotionInfoFactory.jclinitDone <- FALSE
GameInputMotionInfoFactory.jclinit <- function() {
    if (!GameInputMotionInfoFactory.jclinitDone) {
        GameInputMotionInfoFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameInputMotionInfoFactory.jfields <- function(this) {
    invisible(NULL)
}
GameInputMotionInfoFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameInputMotionInfoFactory.jfields(this)
    invisible(this)
}
GameInputMotionInfoFactory.jnew_0 <- function() { this <- JR.newObject(GameInputMotionInfoFactory.jclass); GameInputMotionInfoFactory.jinit_0(this); this }

GameInputMotionInfoFactory.jm_getInstance_0 <- function() {
        SDK_VERSION <- JR.send(AndroidInfoFactory.jm_getInstance_0(), "jm_getVersion_0")
        if (SDK_VERSION <= 4) {
            return(GameInputMotionInfoAPI1.jm_getInstance_0())
        } else {
            return(GameInputMotionInfoAPI5.jm_getInstance_0())
        }
}



