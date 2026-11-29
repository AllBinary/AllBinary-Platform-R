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

GameInfoData.jclass <- JR.newClass("GameInfoData", function() JObject.jclass, function() list(),
    list(GAME_TYPE = NULL, GAME_MODE = NULL, PLAYER_TYPE = NULL, HIGHEST_LEVEL = NULL, CURRENT_LEVEL = NULL, SOFTWARE_INFORMATION = NULL), FALSE)
GameInfoData.jcell_instance <- NULL
GameInfoData.jclinitDone <- FALSE
GameInfoData.jclinit <- function() {
    if (!GameInfoData.jclinitDone) {
        GameInfoData.jclinitDone <<- TRUE
        GameInfoData.jcell_instance <<- GameInfoData.jnew_0()
    }
    invisible(NULL)
}
GameInfoData.jstatic_instance <- function() { GameInfoData.jclinit(); GameInfoData.jcell_instance }
GameInfoData.jsetstatic_instance <- function(jvalue) { GameInfoData.jclinit(); GameInfoData.jcell_instance <<- jvalue; invisible(jvalue) }

GameInfoData.jfields <- function(this) {
    this$GAME_TYPE <- "GAME_TYPE"
    this$GAME_MODE <- "GAME_MODE"
    this$PLAYER_TYPE <- "PLAYER_TYPE"
    this$HIGHEST_LEVEL <- "HIGHEST_LEVEL"
    this$CURRENT_LEVEL <- "CURRENT_LEVEL"
    this$SOFTWARE_INFORMATION <- "SOFTWARE_INFORMATION"
    invisible(NULL)
}

GameInfoData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameInfoData.jfields(this)
    invisible(this)
}
GameInfoData.jnew_0 <- function() { this <- JR.newObject(GameInfoData.jclass); GameInfoData.jinit_0(this); this }

GameInfoData.jm_getInstance_0 <- function() {
        return(GameInfoData.jstatic_instance())
}



