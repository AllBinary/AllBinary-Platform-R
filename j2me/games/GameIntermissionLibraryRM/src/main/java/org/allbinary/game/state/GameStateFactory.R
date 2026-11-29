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
# package org.allbinary.game.state

GameStateFactory.jclass <- JR.newClass("GameStateFactory", function() JObject.jclass, function() list(),
    list(index = 0, NO_GAME_STATE = NULL, PLAYING_GAME_STATE = NULL, SHOW_END_RESULT_GAME_STATE = NULL, SHOW_HIGH_SCORE_GAME_STATE = NULL), FALSE)
GameStateFactory.jcell_instance <- NULL
GameStateFactory.jclinitDone <- FALSE
GameStateFactory.jclinit <- function() {
    if (!GameStateFactory.jclinitDone) {
        GameStateFactory.jclinitDone <<- TRUE
        GameStateFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
GameStateFactory.jstatic_instance <- function() { GameStateFactory.jclinit(); GameStateFactory.jcell_instance }
GameStateFactory.jsetstatic_instance <- function(jvalue) { GameStateFactory.jclinit(); GameStateFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameStateFactory.jfields <- function(this) {
    this$index <- 0
    this$NO_GAME_STATE <- JR.send(this, "jm_createGameState_1", "NO_GAME_STATE")
    this$PLAYING_GAME_STATE <- JR.send(this, "jm_createGameState_1", "PLAYING_GAME_STATE")
    this$SHOW_END_RESULT_GAME_STATE <- JR.send(this, "jm_createGameState_1", "SHOW_END_RESULT_GAME_STATE")
    this$SHOW_HIGH_SCORE_GAME_STATE <- JR.send(this, "jm_createGameState_1", "SHOW_HIGH_SCORE_GAME_STATE")
    invisible(NULL)
}

GameStateFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameStateFactory.jfields(this)
    invisible(this)
}
GameStateFactory.jnew_0 <- function() { this <- JR.newObject(GameStateFactory.jclass); GameStateFactory.jinit_0(this); this }

GameStateFactory.jm_getInstance_0 <- function() {
        if (JR.same(GameStateFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            GameStateFactory.jsetstatic_instance(GameStateFactory.jnew_0())
        }
        return(GameStateFactory.jstatic_instance())
}

GameStateFactory.jvm_createGameState_1 <- function(this, name) {
        return(GameState.jnew_2(name, { jvalue <- this$index; this$index <- JR.i32(jvalue + 1); jvalue }))
}
JR.defineMethod(GameStateFactory.jclass, "jm_createGameState_1", GameStateFactory.jvm_createGameState_1)



