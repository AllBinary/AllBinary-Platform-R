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

GameInfoCopyFactory.jclass <- JR.newClass("GameInfoCopyFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
GameInfoCopyFactory.jclinitDone <- FALSE
GameInfoCopyFactory.jclinit <- function() {
    if (!GameInfoCopyFactory.jclinitDone) {
        GameInfoCopyFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameInfoCopyFactory.jfields <- function(this) {
    invisible(NULL)
}
GameInfoCopyFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameInfoCopyFactory.jfields(this)
    invisible(this)
}
GameInfoCopyFactory.jnew_0 <- function() { this <- JR.newObject(GameInfoCopyFactory.jclass); GameInfoCopyFactory.jinit_0(this); this }

GameInfoCopyFactory.jm_getInstanceMaxLevel_2 <- function(gameInfo, maxLevel) {
        return(GameInfo.jnew_5(JR.send(gameInfo, "jm_getGameType_0"), JR.send(gameInfo, "jm_getGameMode_0"), JR.send(gameInfo, "jm_getPlayerType_0"), maxLevel, JR.send(gameInfo, "jm_getCurrentLevel_0")))
}

GameInfoCopyFactory.jm_getInstance_1 <- function(gameInfo) {
        return(GameInfo.jnew_5(JR.send(gameInfo, "jm_getGameType_0"), JR.send(gameInfo, "jm_getGameMode_0"), JR.send(gameInfo, "jm_getPlayerType_0"), JR.send(gameInfo, "jm_getHighestLevel_0"), JR.send(gameInfo, "jm_getCurrentLevel_0")))
}



