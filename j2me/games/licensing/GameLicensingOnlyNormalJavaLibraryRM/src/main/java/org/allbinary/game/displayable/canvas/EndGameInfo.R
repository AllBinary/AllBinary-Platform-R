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

EndGameInfo.jclass <- JR.newClass("EndGameInfo", function() JObject.jclass, function() list(),
    list(NORMAL_GAME_OVER = NULL, NORMAL_GAME_OVER_WIN = NULL, gameOverStr = NULL, winStr = NULL), FALSE)
EndGameInfo.jclinitDone <- FALSE
EndGameInfo.jclinit <- function() {
    if (!EndGameInfo.jclinitDone) {
        EndGameInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EndGameInfo.jfields <- function(this) {
    this$NORMAL_GAME_OVER <- "Game Over"
    this$NORMAL_GAME_OVER_WIN <- "You Won"
    this$gameOverStr <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$winStr <- this$gameOverStr
    invisible(NULL)
}

EndGameInfo.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EndGameInfo.jfields(this)
    invisible(this)
}
EndGameInfo.jnew_0 <- function() { this <- JR.newObject(EndGameInfo.jclass); EndGameInfo.jinit_0(this); this }

EndGameInfo.jvm_update_2 <- function(this, gameInfo, myCanvas) {
        JR.send(this, "jm_setGameOverStr_1", this$NORMAL_GAME_OVER)
        JR.send(this, "jm_setWinStr_1", this$NORMAL_GAME_OVER_WIN)
}
JR.defineMethod(EndGameInfo.jclass, "jm_update_2", EndGameInfo.jvm_update_2)

EndGameInfo.jvm_getGameOverStr_0 <- function(this) {
        return(this$gameOverStr)
}
JR.defineMethod(EndGameInfo.jclass, "jm_getGameOverStr_0", EndGameInfo.jvm_getGameOverStr_0)

EndGameInfo.jvm_setGameOverStr_1 <- function(this, gameOverStr) {
        this$gameOverStr <- gameOverStr
}
JR.defineMethod(EndGameInfo.jclass, "jm_setGameOverStr_1", EndGameInfo.jvm_setGameOverStr_1)

EndGameInfo.jvm_getWinStr_0 <- function(this) {
        return(this$winStr)
}
JR.defineMethod(EndGameInfo.jclass, "jm_getWinStr_0", EndGameInfo.jvm_getWinStr_0)

EndGameInfo.jvm_setWinStr_1 <- function(this, winStr) {
        this$winStr <- winStr
}
JR.defineMethod(EndGameInfo.jclass, "jm_setWinStr_1", EndGameInfo.jvm_setWinStr_1)



