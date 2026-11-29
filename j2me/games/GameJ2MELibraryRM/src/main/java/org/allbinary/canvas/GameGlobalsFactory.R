# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.canvas

GameGlobalsFactory.jclass <- JR.newClass("GameGlobalsFactory", function() JObject.jclass, function() list(),
    list(newCanvas = FALSE, newDisplaybleTime = 0, point = NULL), FALSE)
GameGlobalsFactory.jcell_instance <- NULL
GameGlobalsFactory.jclinitDone <- FALSE
GameGlobalsFactory.jclinit <- function() {
    if (!GameGlobalsFactory.jclinitDone) {
        GameGlobalsFactory.jclinitDone <<- TRUE
        GameGlobalsFactory.jcell_instance <<- GameGlobalsFactory.jnew_0()
    }
    invisible(NULL)
}
GameGlobalsFactory.jstatic_instance <- function() { GameGlobalsFactory.jclinit(); GameGlobalsFactory.jcell_instance }
GameGlobalsFactory.jsetstatic_instance <- function(jvalue) { GameGlobalsFactory.jclinit(); GameGlobalsFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameGlobalsFactory.jfields <- function(this) {
    this$newCanvas <- TRUE
    this$newDisplaybleTime <- Integer.jstatic_MIN_VALUE()
    this$point <- JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO")
    invisible(NULL)
}
GameGlobalsFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameGlobalsFactory.jfields(this)
    invisible(this)
}
GameGlobalsFactory.jnew_0 <- function() { this <- JR.newObject(GameGlobalsFactory.jclass); GameGlobalsFactory.jinit_0(this); this }

GameGlobalsFactory.jm_getInstance_0 <- function() {
        return(GameGlobalsFactory.jstatic_instance())
}



