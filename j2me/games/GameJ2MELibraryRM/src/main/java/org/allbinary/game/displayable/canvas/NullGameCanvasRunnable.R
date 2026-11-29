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
# package org.allbinary.game.displayable.canvas

NullGameCanvasRunnable.jclass <- JR.newClass("NullGameCanvasRunnable", function() JObject.jclass, function() list(GameCanvasRunnableInterface.jclass),
    list(gameStateFactory = NULL), FALSE)
NullGameCanvasRunnable.jcell_NULL_GAME_CANVAS_RUNNABLE <- NULL
NullGameCanvasRunnable.jclinitDone <- FALSE
NullGameCanvasRunnable.jclinit <- function() {
    if (!NullGameCanvasRunnable.jclinitDone) {
        NullGameCanvasRunnable.jclinitDone <<- TRUE
        NullGameCanvasRunnable.jcell_NULL_GAME_CANVAS_RUNNABLE <<- NullGameCanvasRunnable.jnew_0()
    }
    invisible(NULL)
}
NullGameCanvasRunnable.jstatic_NULL_GAME_CANVAS_RUNNABLE <- function() { NullGameCanvasRunnable.jclinit(); NullGameCanvasRunnable.jcell_NULL_GAME_CANVAS_RUNNABLE }
NullGameCanvasRunnable.jsetstatic_NULL_GAME_CANVAS_RUNNABLE <- function(jvalue) { NullGameCanvasRunnable.jclinit(); NullGameCanvasRunnable.jcell_NULL_GAME_CANVAS_RUNNABLE <<- jvalue; invisible(jvalue) }

NullGameCanvasRunnable.jfields <- function(this) {
    this$gameStateFactory <- GameStateFactory.jm_getInstance_0()
    invisible(NULL)
}
NullGameCanvasRunnable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullGameCanvasRunnable.jfields(this)
    invisible(this)
}
NullGameCanvasRunnable.jnew_0 <- function() { this <- JR.newObject(NullGameCanvasRunnable.jclass); NullGameCanvasRunnable.jinit_0(this); this }

NullGameCanvasRunnable.jvm_getTitle_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_getTitle_0", NullGameCanvasRunnable.jvm_getTitle_0)

NullGameCanvasRunnable.jvm_isInitialized_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_isInitialized_0", NullGameCanvasRunnable.jvm_isInitialized_0)

NullGameCanvasRunnable.jvm_isPaused_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_isPaused_0", NullGameCanvasRunnable.jvm_isPaused_0)

NullGameCanvasRunnable.jvm_unPause_0 <- function(this) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_unPause_0", NullGameCanvasRunnable.jvm_unPause_0)

NullGameCanvasRunnable.jvm_pause_0 <- function(this) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_pause_0", NullGameCanvasRunnable.jvm_pause_0)

NullGameCanvasRunnable.jvm_isHighScoreSubmitted_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_isHighScoreSubmitted_0", NullGameCanvasRunnable.jvm_isHighScoreSubmitted_0)

NullGameCanvasRunnable.jvm_setHighScoreSubmitted_1 <- function(this, highScoreSubmitted) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_setHighScoreSubmitted_1", NullGameCanvasRunnable.jvm_setHighScoreSubmitted_1)

NullGameCanvasRunnable.jvm_processGameOver_0 <- function(this) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_processGameOver_0", NullGameCanvasRunnable.jvm_processGameOver_0)

NullGameCanvasRunnable.jvm_isGameOver_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_isGameOver_0", NullGameCanvasRunnable.jvm_isGameOver_0)

NullGameCanvasRunnable.jvm_initCommands_1 <- function(this, cmdListener) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_initCommands_1", NullGameCanvasRunnable.jvm_initCommands_1)

NullGameCanvasRunnable.jvm_getCurrentStateHashtable_0 <- function(this) {
        return(JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE"))
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_getCurrentStateHashtable_0", NullGameCanvasRunnable.jvm_getCurrentStateHashtable_0)

NullGameCanvasRunnable.jvm_getLoadStateHashtable_0 <- function(this) {
        return(JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE"))
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_getLoadStateHashtable_0", NullGameCanvasRunnable.jvm_getLoadStateHashtable_0)

NullGameCanvasRunnable.jvm_setLoadStateHashtable_1 <- function(this, hashtable) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_setLoadStateHashtable_1", NullGameCanvasRunnable.jvm_setLoadStateHashtable_1)

NullGameCanvasRunnable.jvm_getType_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_getType_0", NullGameCanvasRunnable.jvm_getType_0)

NullGameCanvasRunnable.jvm_setGameState_1 <- function(this, gameState) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_setGameState_1", NullGameCanvasRunnable.jvm_setGameState_1)

NullGameCanvasRunnable.jvm_getGameState_0 <- function(this) {
        return(JR.get(this$gameStateFactory, "NO_GAME_STATE"))
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_getGameState_0", NullGameCanvasRunnable.jvm_getGameState_0)

NullGameCanvasRunnable.jvm_itemStateChanged_1 <- function(this, item) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_itemStateChanged_1", NullGameCanvasRunnable.jvm_itemStateChanged_1)

NullGameCanvasRunnable.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_paint_1", NullGameCanvasRunnable.jvm_paint_1)

NullGameCanvasRunnable.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_paintThreed_1", NullGameCanvasRunnable.jvm_paintThreed_1)

NullGameCanvasRunnable.jvm_isRunning_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_isRunning_0", NullGameCanvasRunnable.jvm_isRunning_0)

NullGameCanvasRunnable.jvm_setRunning_1 <- function(this, isRunning) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_setRunning_1", NullGameCanvasRunnable.jvm_setRunning_1)

NullGameCanvasRunnable.jvm_setThread_1 <- function(this, thread) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_setThread_1", NullGameCanvasRunnable.jvm_setThread_1)

NullGameCanvasRunnable.jvm_run_0 <- function(this) {
}
JR.defineMethod(NullGameCanvasRunnable.jclass, "jm_run_0", NullGameCanvasRunnable.jvm_run_0)



