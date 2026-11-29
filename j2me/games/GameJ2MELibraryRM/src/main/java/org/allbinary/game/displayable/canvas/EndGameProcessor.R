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

EndGameProcessor.jclass <- JR.newClass("EndGameProcessor", function() Processor.jclass, function() list(),
    list(gameStateFactory = NULL, gameCanvas = NULL, WAIT = 0), FALSE)
EndGameProcessor.jclinitDone <- FALSE
EndGameProcessor.jclinit <- function() {
    if (!EndGameProcessor.jclinitDone) {
        EndGameProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EndGameProcessor.jfields <- function(this) {
    this$gameStateFactory <- GameStateFactory.jm_getInstance_0()
    invisible(NULL)
    this$WAIT <- 5000
    invisible(NULL)
}

EndGameProcessor.jinit_1 <- function(this, gameCanvas) {
    Processor.jinit_0(this)
    EndGameProcessor.jfields(this)
        this$gameCanvas <- gameCanvas
    invisible(this)
}
EndGameProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(EndGameProcessor.jclass); EndGameProcessor.jinit_1(this, jp1); this }

EndGameProcessor.jvm_process_0 <- function(this) {
        if (JR.send(this$gameCanvas, "jm_isHighScoreSubmitted_0")) {
            if (JR.send(JR.send(this$gameCanvas, "jm_getGameStateTimeHelper_0"), "jm_isElapsedTNT_1", this$WAIT)) {
                if (JR.same(JR.send(this$gameCanvas, "jm_getGameState_0"), JR.get(this$gameStateFactory, "SHOW_END_RESULT_GAME_STATE"))) {
                    highScoresBase <- JR.get(this$gameCanvas, "highScoresHelper")
                    highScores <- JR.send(highScoresBase, "jm_getSelectedHighScores_0")
                    if (!JR.same(highScores, NullHighScoresSingletonFactory.jm_getInstance_0())) {
                        JR.send(highScoresBase, "jm_selectHighScores_0")
                        JR.send(JR.send(this$gameCanvas, "jm_getRealHighScoresPaintable_0"), "jm_setHighScores_1", highScores)
                        JR.send(this$gameCanvas, "jm_setGameState_1", JR.get(this$gameStateFactory, "SHOW_HIGH_SCORE_GAME_STATE"))
                        JR.send(this$gameCanvas, "jm_setHighScoresPaintable_1", JR.send(this$gameCanvas, "jm_getRealHighScoresPaintable_0"))
                    }
                } else if (JR.same(JR.send(this$gameCanvas, "jm_getGameState_0"), JR.get(this$gameStateFactory, "SHOW_HIGH_SCORE_GAME_STATE"))) {
                    JR.send(this$gameCanvas, "jm_setGameState_1", JR.get(this$gameStateFactory, "SHOW_END_RESULT_GAME_STATE"))
                    JR.send(this$gameCanvas, "jm_setHighScoresPaintable_1", NullPaintable.jm_getInstance_0())
                }
            }
        }
}
JR.defineMethod(EndGameProcessor.jclass, "jm_process_0", EndGameProcessor.jvm_process_0)



