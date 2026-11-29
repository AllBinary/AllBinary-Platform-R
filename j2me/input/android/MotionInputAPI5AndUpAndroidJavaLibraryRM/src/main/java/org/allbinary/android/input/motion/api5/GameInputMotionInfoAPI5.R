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
# package org.allbinary.android.input.motion.api5

GameInputMotionInfoAPI5.jclass <- JR.newClass("GameInputMotionInfoAPI5", function() GameInputMotionInfo.jclass, function() list(),
    list(), FALSE)
GameInputMotionInfoAPI5.jcell_instance <- NULL
GameInputMotionInfoAPI5.jclinitDone <- FALSE
GameInputMotionInfoAPI5.jclinit <- function() {
    if (!GameInputMotionInfoAPI5.jclinitDone) {
        GameInputMotionInfoAPI5.jclinitDone <<- TRUE
        GameInputMotionInfoAPI5.jcell_instance <<- GameInputMotionInfoAPI5.jnew_0()
    }
    invisible(NULL)
}
GameInputMotionInfoAPI5.jstatic_instance <- function() { GameInputMotionInfoAPI5.jclinit(); GameInputMotionInfoAPI5.jcell_instance }
GameInputMotionInfoAPI5.jsetstatic_instance <- function(jvalue) { GameInputMotionInfoAPI5.jclinit(); GameInputMotionInfoAPI5.jcell_instance <<- jvalue; invisible(jvalue) }

GameInputMotionInfoAPI5.jfields <- function(this) {
    invisible(NULL)
}

GameInputMotionInfoAPI5.jinit_0 <- function(this) {
        GameInputMotionInfo.jinit_2(this, Integer.jstatic_MAX_VALUE(), 10)
        GameInputMotionInfoAPI5.jfields(this)
    invisible(this)
}
GameInputMotionInfoAPI5.jnew_0 <- function() { this <- JR.newObject(GameInputMotionInfoAPI5.jclass); GameInputMotionInfoAPI5.jinit_0(this); this }

GameInputMotionInfoAPI5.jm_getInstance_0 <- function() {
        return(GameInputMotionInfoAPI5.jstatic_instance())
}



