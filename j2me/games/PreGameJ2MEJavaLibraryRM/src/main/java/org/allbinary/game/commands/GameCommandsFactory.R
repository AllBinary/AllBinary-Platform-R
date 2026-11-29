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
# package org.allbinary.game.commands

GameCommandsFactory.jclass <- JR.newClass("GameCommandsFactory", function() JObject.jclass, function() list(),
    list(TOGGLE_FULLSCREEN = NULL, TOGGLE_KEYBOARD = NULL, SET_MENU_DISPLAYABLE = NULL, APPLICATION_UPDATE = NULL, DISPLAY_ABOUT = NULL, OPEN_WEB_URL = NULL, CLOSE_OPTIONS = NULL, DISPLAY_OPTIONS = NULL, START_TRACE = NULL, STOP_TRACE = NULL, DEFAULT_OPTIONS = NULL, SHOW_GAME_CANVAS = NULL, CLOSE_AND_SHOW_GAME_CANVAS = NULL, QUIT_COMMAND = NULL, RESTART_COMMAND = NULL, DISPLAY_SAVE_FORM = NULL, SAVE = NULL, DISPLAY_LOAD_FORM = NULL, LOAD_FILE = NULL, DELETE_FILE = NULL, EXIT_COMMAND = NULL, EXIT_WITHOUT_PROGRESS_COMMAND = NULL, START_COMMAND = NULL, CONTINUE_COMMAND = NULL, SELECT_COMMAND = NULL, FEATURE_UPDATE = NULL, BUY_COMMAND = NULL), FALSE)
GameCommandsFactory.jcell_instance <- NULL
GameCommandsFactory.jclinitDone <- FALSE
GameCommandsFactory.jclinit <- function() {
    if (!GameCommandsFactory.jclinitDone) {
        GameCommandsFactory.jclinitDone <<- TRUE
        GameCommandsFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
GameCommandsFactory.jstatic_instance <- function() { GameCommandsFactory.jclinit(); GameCommandsFactory.jcell_instance }
GameCommandsFactory.jsetstatic_instance <- function(jvalue) { GameCommandsFactory.jclinit(); GameCommandsFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameCommandsFactory.jfields <- function(this) {
    this$TOGGLE_FULLSCREEN <- Command.jnew_4("Toggle FullScreen", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$TOGGLE_KEYBOARD <- Command.jnew_4("Keyboard", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$SET_MENU_DISPLAYABLE <- Command.jnew_4("Set Menu Displayable", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$APPLICATION_UPDATE <- Command.jnew_4(JR.get(CommonStrings.jm_getInstance_0(), "UPDATE"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$DISPLAY_ABOUT <- Command.jnew_4(JR.get(CanvasStrings.jm_getInstance_0(), "ABOUT"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 2)
    this$OPEN_WEB_URL <- Command.jnew_4("Open Web URL", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 2)
    this$CLOSE_OPTIONS <- Command.jnew_4("Back", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$DISPLAY_OPTIONS <- Command.jnew_4(JR.get(CanvasStrings.jm_getInstance_0(), "OPTIONS"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 2)
    this$START_TRACE <- Command.jnew_4("Start Trace", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$STOP_TRACE <- Command.jnew_4("Stop Trace", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$DEFAULT_OPTIONS <- Command.jnew_4("Default", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$SHOW_GAME_CANVAS <- Command.jnew_4("Back to Game", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$CLOSE_AND_SHOW_GAME_CANVAS <- Command.jnew_4("Back", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$QUIT_COMMAND <- Command.jnew_4("Quit", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_STOP(), 1)
    this$RESTART_COMMAND <- Command.jnew_4("Restart", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 0)
    this$DISPLAY_SAVE_FORM <- Command.jnew_4("Save To", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 3)
    this$SAVE <- Command.jnew_4("Save", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 3)
    this$DISPLAY_LOAD_FORM <- Command.jnew_4("Load", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 3)
    this$LOAD_FILE <- Command.jnew_4("Load File", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 3)
    this$DELETE_FILE <- Command.jnew_4("Delete File", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$EXIT_COMMAND <- Command.jnew_4("Exit", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_EXIT(), 2)
    this$EXIT_WITHOUT_PROGRESS_COMMAND <- Command.jnew_4("Exit Without Progress", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_EXIT(), 2)
    this$START_COMMAND <- Command.jnew_4(JR.get(CommonStrings.jm_getInstance_0(), "START"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$CONTINUE_COMMAND <- Command.jnew_4("Continue", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$SELECT_COMMAND <- Command.jnew_4("Select", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$FEATURE_UPDATE <- Command.jnew_4("Feature Update", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    this$BUY_COMMAND <- Command.jnew_4("BUY", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Command.jstatic_SCREEN(), 1)
    invisible(NULL)
}

GameCommandsFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameCommandsFactory.jfields(this)
    invisible(this)
}
GameCommandsFactory.jnew_0 <- function() { this <- JR.newObject(GameCommandsFactory.jclass); GameCommandsFactory.jinit_0(this); this }

GameCommandsFactory.jm_getInstance_0 <- function() {
        if (JR.same(GameCommandsFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            GameCommandsFactory.jsetstatic_instance(GameCommandsFactory.jnew_0())
        }
        return(GameCommandsFactory.jstatic_instance())
}



