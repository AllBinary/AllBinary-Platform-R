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
# package org.allbinary.game.displayable.canvas

GameEventHandlerUtil.jclass <- JR.newClass("GameEventHandlerUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
GameEventHandlerUtil.jclinitDone <- FALSE
GameEventHandlerUtil.jclinit <- function() {
    if (!GameEventHandlerUtil.jclinitDone) {
        GameEventHandlerUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameEventHandlerUtil.jfields <- function(this) {
    invisible(NULL)
}
GameEventHandlerUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameEventHandlerUtil.jfields(this)
    invisible(this)
}
GameEventHandlerUtil.jnew_0 <- function() { this <- JR.newObject(GameEventHandlerUtil.jclass); GameEventHandlerUtil.jinit_0(this); this }

GameEventHandlerUtil.jm_removeAllListeners_0 <- function() {
        JR.send(BasicMotionGesturesHandler.jm_getInstance_0(), "jm_removeAllListeners_0")
        JR.send(GameKeyEventHandler.jm_getInstance_0(), "jm_removeAllListeners_0")
        JR.send(GameInputMotionEventProcessorFactory.jm_getInstance_0(), "jm_addListener_0")
}



