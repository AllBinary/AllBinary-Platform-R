# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

RaceGameStateFactory.jclass <- JR.newClass("RaceGameStateFactory", function() JObject.jclass, function() list(),
    list(START_GAME_STATE = NULL, YELLOW_LIGHT_GAME_STATE = NULL, RED_LIGHT_GAME_STATE = NULL), FALSE)
RaceGameStateFactory.jcell_instance <- NULL
RaceGameStateFactory.jclinitDone <- FALSE
RaceGameStateFactory.jclinit <- function() {
    if (!RaceGameStateFactory.jclinitDone) {
        RaceGameStateFactory.jclinitDone <<- TRUE
        RaceGameStateFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
RaceGameStateFactory.jstatic_instance <- function() { RaceGameStateFactory.jclinit(); RaceGameStateFactory.jcell_instance }
RaceGameStateFactory.jsetstatic_instance <- function(jvalue) { RaceGameStateFactory.jclinit(); RaceGameStateFactory.jcell_instance <<- jvalue; invisible(jvalue) }

RaceGameStateFactory.jfields <- function(this) {
    this$START_GAME_STATE <- JR.send(GameStateFactory.jm_getInstance_0(), "jm_createGameState_1", "START_GAME_STATE")
    this$YELLOW_LIGHT_GAME_STATE <- JR.send(GameStateFactory.jm_getInstance_0(), "jm_createGameState_1", "YELLOW_LIGHT_GAME_STATE")
    this$RED_LIGHT_GAME_STATE <- JR.send(GameStateFactory.jm_getInstance_0(), "jm_createGameState_1", "RED_LIGHT_GAME_STATE")
    invisible(NULL)
}
RaceGameStateFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RaceGameStateFactory.jfields(this)
    invisible(this)
}
RaceGameStateFactory.jnew_0 <- function() { this <- JR.newObject(RaceGameStateFactory.jclass); RaceGameStateFactory.jinit_0(this); this }

RaceGameStateFactory.jm_getInstance_0 <- function() {
        if (JR.same(RaceGameStateFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            RaceGameStateFactory.jsetstatic_instance(RaceGameStateFactory.jnew_0())
        }
        return(RaceGameStateFactory.jstatic_instance())
}



