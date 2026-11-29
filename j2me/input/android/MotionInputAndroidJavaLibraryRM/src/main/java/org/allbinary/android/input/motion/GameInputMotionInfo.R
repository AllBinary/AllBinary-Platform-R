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

GameInputMotionInfo.jclass <- JR.newClass("GameInputMotionInfo", function() JObject.jclass, function() list(),
    list(MAX_API = 0, MAX_POINTERS = 0), FALSE)
GameInputMotionInfo.jclinitDone <- FALSE
GameInputMotionInfo.jclinit <- function() {
    if (!GameInputMotionInfo.jclinitDone) {
        GameInputMotionInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameInputMotionInfo.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GameInputMotionInfo.jinit_2 <- function(this, maxApi, maxPointers) {
    JObject.jinit_0(this)
    GameInputMotionInfo.jfields(this)
        this$MAX_API <- maxApi
        this$MAX_POINTERS <- maxPointers
    invisible(this)
}
GameInputMotionInfo.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GameInputMotionInfo.jclass); GameInputMotionInfo.jinit_2(this, jp1, jp2); this }



