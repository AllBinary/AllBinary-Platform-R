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
# package org.allbinary.game

GameStrings.jclass <- JR.newClass("GameStrings", function() JObject.jclass, function() list(),
    list(PROCESS_TICK = NULL, ON_GAME_INITIALIZED = NULL, UPDATESURFACE = NULL, ON_SET_DISPLAYABLE = NULL, UNPAUSE = NULL, TOGGLE_MENU = NULL, SET_GAME_OVER = NULL, GAME_STATE = NULL, SET_GAME_STATE = NULL, STOP_GAME_CANVAS_RUNNABLE_INTERFACE = NULL), FALSE)
GameStrings.jcell_instance <- NULL
GameStrings.jclinitDone <- FALSE
GameStrings.jclinit <- function() {
    if (!GameStrings.jclinitDone) {
        GameStrings.jclinitDone <<- TRUE
        GameStrings.jcell_instance <<- GameStrings.jnew_0()
    }
    invisible(NULL)
}
GameStrings.jstatic_instance <- function() { GameStrings.jclinit(); GameStrings.jcell_instance }
GameStrings.jsetstatic_instance <- function(jvalue) { GameStrings.jclinit(); GameStrings.jcell_instance <<- jvalue; invisible(jvalue) }

GameStrings.jfields <- function(this) {
    this$PROCESS_TICK <- "processTick"
    this$ON_GAME_INITIALIZED <- "onGameInitialized"
    this$UPDATESURFACE <- "updateSurface"
    this$ON_SET_DISPLAYABLE <- "onSetDisplayable"
    this$UNPAUSE <- "unPause"
    this$TOGGLE_MENU <- "toggleMenu"
    this$SET_GAME_OVER <- "setGameOver"
    this$GAME_STATE <- "Game State: "
    this$SET_GAME_STATE <- "setGameState"
    this$STOP_GAME_CANVAS_RUNNABLE_INTERFACE <- "stopGameCanvasRunnableInterface"
    invisible(NULL)
}
GameStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameStrings.jfields(this)
    invisible(this)
}
GameStrings.jnew_0 <- function() { this <- JR.newObject(GameStrings.jclass); GameStrings.jinit_0(this); this }

GameStrings.jm_getInstance_0 <- function() {
        return(GameStrings.jstatic_instance())
}



