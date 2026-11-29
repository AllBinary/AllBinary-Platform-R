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
# package org.allbinary.game.input.event

GameKeyEventUtil.jclass <- JR.newClass("GameKeyEventUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
GameKeyEventUtil.jclinitDone <- FALSE
GameKeyEventUtil.jclinit <- function() {
    if (!GameKeyEventUtil.jclinitDone) {
        GameKeyEventUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameKeyEventUtil.jfields <- function(this) {
    invisible(NULL)
}

GameKeyEventUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameKeyEventUtil.jfields(this)
    invisible(this)
}
GameKeyEventUtil.jnew_0 <- function() { this <- JR.newObject(GameKeyEventUtil.jclass); GameKeyEventUtil.jinit_0(this); this }

GameKeyEventUtil.jm_getKey_1 <- function(anyType) {
        gameKeyEvent <- anyType
        return(JR.send(gameKeyEvent, "jm_getKey_0"))
}



