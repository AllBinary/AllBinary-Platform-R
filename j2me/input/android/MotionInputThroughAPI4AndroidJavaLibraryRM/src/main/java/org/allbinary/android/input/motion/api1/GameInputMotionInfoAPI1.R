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
# package org.allbinary.android.input.motion.api1

GameInputMotionInfoAPI1.jclass <- JR.newClass("GameInputMotionInfoAPI1", function() GameInputMotionInfo.jclass, function() list(),
    list(), FALSE)
GameInputMotionInfoAPI1.jcell_instance <- NULL
GameInputMotionInfoAPI1.jclinitDone <- FALSE
GameInputMotionInfoAPI1.jclinit <- function() {
    if (!GameInputMotionInfoAPI1.jclinitDone) {
        GameInputMotionInfoAPI1.jclinitDone <<- TRUE
        GameInputMotionInfoAPI1.jcell_instance <<- GameInputMotionInfoAPI1.jnew_0()
    }
    invisible(NULL)
}
GameInputMotionInfoAPI1.jstatic_instance <- function() { GameInputMotionInfoAPI1.jclinit(); GameInputMotionInfoAPI1.jcell_instance }
GameInputMotionInfoAPI1.jsetstatic_instance <- function(jvalue) { GameInputMotionInfoAPI1.jclinit(); GameInputMotionInfoAPI1.jcell_instance <<- jvalue; invisible(jvalue) }

GameInputMotionInfoAPI1.jfields <- function(this) {
    invisible(NULL)
}

GameInputMotionInfoAPI1.jinit_0 <- function(this) {
        GameInputMotionInfo.jinit_2(this, 4, 1)
        GameInputMotionInfoAPI1.jfields(this)
    invisible(this)
}
GameInputMotionInfoAPI1.jnew_0 <- function() { this <- JR.newObject(GameInputMotionInfoAPI1.jclass); GameInputMotionInfoAPI1.jinit_0(this); this }

GameInputMotionInfoAPI1.jm_getInstance_0 <- function() {
        return(GameInputMotionInfoAPI1.jstatic_instance())
}



