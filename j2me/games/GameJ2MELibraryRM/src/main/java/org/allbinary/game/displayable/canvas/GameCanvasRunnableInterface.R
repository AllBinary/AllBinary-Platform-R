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

GameCanvasRunnableInterface.jclass <- JR.newClass("GameCanvasRunnableInterface", function() NULL, function() list(RunnableInterface.jclass, PaintableInterface.jclass, ItemStateListener.jclass, GameStateCompositeInterface.jclass),
    list(), TRUE)
GameCanvasRunnableInterface.jclinitDone <- FALSE
GameCanvasRunnableInterface.jclinit <- function() {
    if (!GameCanvasRunnableInterface.jclinitDone) {
        GameCanvasRunnableInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_getTitle_0")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_isInitialized_0")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_isPaused_0")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_unPause_0")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_pause_0")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_isHighScoreSubmitted_0")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_setHighScoreSubmitted_1")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_processGameOver_0")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_isGameOver_0")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_initCommands_1")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_getCurrentStateHashtable_0")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_getLoadStateHashtable_0")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_setLoadStateHashtable_1")
JR.declareMethod(GameCanvasRunnableInterface.jclass, "jm_getType_0")



