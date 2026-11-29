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

IntermissionFactory.jclass <- JR.newClass("IntermissionFactory", function() JObject.jclass, function() list(),
    list(START_LEVEL_INTERMISSION_GAME_STATE = NULL, WAIT_LEVEL_INTERMISSION_GAME_STATE = NULL, SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE = NULL, SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE = NULL), FALSE)
IntermissionFactory.jcell_instance <- NULL
IntermissionFactory.jclinitDone <- FALSE
IntermissionFactory.jclinit <- function() {
    if (!IntermissionFactory.jclinitDone) {
        IntermissionFactory.jclinitDone <<- TRUE
        IntermissionFactory.jcell_instance <<- IntermissionFactory.jnew_0()
    }
    invisible(NULL)
}
IntermissionFactory.jstatic_instance <- function() { IntermissionFactory.jclinit(); IntermissionFactory.jcell_instance }
IntermissionFactory.jsetstatic_instance <- function(jvalue) { IntermissionFactory.jclinit(); IntermissionFactory.jcell_instance <<- jvalue; invisible(jvalue) }

IntermissionFactory.jfields <- function(this) {
    this$START_LEVEL_INTERMISSION_GAME_STATE <- JR.send(GameStateFactory.jm_getInstance_0(), "jm_createGameState_1", "START_LEVEL_INTERMISSION_GAME_STATE")
    this$WAIT_LEVEL_INTERMISSION_GAME_STATE <- JR.send(GameStateFactory.jm_getInstance_0(), "jm_createGameState_1", "WAIT_LEVEL_INTERMISSION_GAME_STATE")
    this$SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE <- JR.send(GameStateFactory.jm_getInstance_0(), "jm_createGameState_1", "SHOW_RESULTS_LEVEL_INTERMISSION_GAME_STATE")
    this$SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE <- JR.send(GameStateFactory.jm_getInstance_0(), "jm_createGameState_1", "SHOW_HIGH_SCORE_LEVEL_INTERMISSION_GAME_STATE")
    invisible(NULL)
}
IntermissionFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    IntermissionFactory.jfields(this)
    invisible(this)
}
IntermissionFactory.jnew_0 <- function() { this <- JR.newObject(IntermissionFactory.jclass); IntermissionFactory.jinit_0(this); this }

IntermissionFactory.jm_getInstance_0 <- function() {
        return(IntermissionFactory.jstatic_instance())
}



