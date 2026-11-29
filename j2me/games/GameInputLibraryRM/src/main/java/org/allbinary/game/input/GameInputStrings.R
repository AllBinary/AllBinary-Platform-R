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
# package org.allbinary.game.input

GameInputStrings.jclass <- JR.newClass("GameInputStrings", function() JObject.jclass, function() list(),
    list(PROCESS_INPUT = NULL, KEY_PRESSED = NULL, KEY_RELEASED = NULL, KEY_REPEATED = NULL, ON_PRESS_GAME_KEY = NULL, ON_DOWN_GAME_KEY = NULL, ON_UP_GAME_KEY = NULL, NO_KEY = NULL, ADD_KEY_EVENT = NULL, REMOVE_KEY_EVENT = NULL, STRAFE_LEFT = NULL, STRAFE_RIGHT = NULL, PROCESS_MOTION_INPUT = NULL, UDPATE_CURRENT_TOUCH_INPUT_FACTORY = NULL, ENABLE_PLAYER_GAME_INPUTS = NULL, ENABLE_PLAYER_GAME_INPUT = NULL), FALSE)
GameInputStrings.jcell_instance <- NULL
GameInputStrings.jclinitDone <- FALSE
GameInputStrings.jclinit <- function() {
    if (!GameInputStrings.jclinitDone) {
        GameInputStrings.jclinitDone <<- TRUE
        GameInputStrings.jcell_instance <<- GameInputStrings.jnew_0()
    }
    invisible(NULL)
}
GameInputStrings.jstatic_instance <- function() { GameInputStrings.jclinit(); GameInputStrings.jcell_instance }
GameInputStrings.jsetstatic_instance <- function(jvalue) { GameInputStrings.jclinit(); GameInputStrings.jcell_instance <<- jvalue; invisible(jvalue) }

GameInputStrings.jfields <- function(this) {
    this$PROCESS_INPUT <- "processInput"
    this$KEY_PRESSED <- "keyPressed"
    this$KEY_RELEASED <- "keyReleased"
    this$KEY_REPEATED <- "keyRepeated"
    this$ON_PRESS_GAME_KEY <- "onPressGameKeyEvent"
    this$ON_DOWN_GAME_KEY <- "onDownGameKeyEvent"
    this$ON_UP_GAME_KEY <- "onUpGameKeyEvent"
    this$NO_KEY <- "Key Code Not Mapped For Game: "
    this$ADD_KEY_EVENT <- "addGameKeyEvent"
    this$REMOVE_KEY_EVENT <- "removeGameKeyEvent"
    this$STRAFE_LEFT <- "strafeLeft"
    this$STRAFE_RIGHT <- "strafeRight"
    this$PROCESS_MOTION_INPUT <- "processMotionInput"
    this$UDPATE_CURRENT_TOUCH_INPUT_FACTORY <- "updateCurrentTouchInputFactory"
    this$ENABLE_PLAYER_GAME_INPUTS <- "Enabling PlayerGameInputs: "
    this$ENABLE_PLAYER_GAME_INPUT <- "Enabling PlayerGameInput: "
    invisible(NULL)
}
GameInputStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameInputStrings.jfields(this)
    invisible(this)
}
GameInputStrings.jnew_0 <- function() { this <- JR.newObject(GameInputStrings.jclass); GameInputStrings.jinit_0(this); this }

GameInputStrings.jm_getInstance_0 <- function() {
        return(GameInputStrings.jstatic_instance())
}



