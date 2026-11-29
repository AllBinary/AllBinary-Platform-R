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
# package org.allbinary.game.score

HighScoresCanvasInputProcessor.jclass <- JR.newClass("HighScoresCanvasInputProcessor", function() PlayerGameInput.jclass, function() list(),
    list(highScoresCanvas = NULL), FALSE)
HighScoresCanvasInputProcessor.jclinitDone <- FALSE
HighScoresCanvasInputProcessor.jclinit <- function() {
    if (!HighScoresCanvasInputProcessor.jclinitDone) {
        HighScoresCanvasInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HighScoresCanvasInputProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

HighScoresCanvasInputProcessor.jinit_1 <- function(this, highScoresCanvas) {
        PlayerGameInput.jinit_3(this, BasicArrayListD.jnew_0(), BasicArrayListD.jnew_0(), JR.i32(-1))
        HighScoresCanvasInputProcessor.jfields(this)
        this$highScoresCanvas <- highScoresCanvas
    invisible(this)
}
HighScoresCanvasInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(HighScoresCanvasInputProcessor.jclass); HighScoresCanvasInputProcessor.jinit_1(this, jp1); this }

HighScoresCanvasInputProcessor.jvm_open_0 <- function(this) {
}
JR.defineMethod(HighScoresCanvasInputProcessor.jclass, "jm_open_0", HighScoresCanvasInputProcessor.jvm_open_0)

HighScoresCanvasInputProcessor.jvm_close_0 <- function(this) {
}
JR.defineMethod(HighScoresCanvasInputProcessor.jclass, "jm_close_0", HighScoresCanvasInputProcessor.jvm_close_0)

HighScoresCanvasInputProcessor.jvm_onPressGameKeyEvent_1 <- function(this, gameKeyEvent) {
        JR.sendSuper(HighScoresCanvasInputProcessor.jclass, this, "jm_onPressGameKeyEvent_1", gameKeyEvent)
        JR.send(this, "jm_update_0")
}
JR.defineMethod(HighScoresCanvasInputProcessor.jclass, "jm_onPressGameKeyEvent_1", HighScoresCanvasInputProcessor.jvm_onPressGameKeyEvent_1)

HighScoresCanvasInputProcessor.jvm_onDownGameKeyEvent_1 <- function(this, gameKeyEvent) {
        JR.sendSuper(HighScoresCanvasInputProcessor.jclass, this, "jm_onDownGameKeyEvent_1", gameKeyEvent)
        JR.send(this, "jm_update_0")
}
JR.defineMethod(HighScoresCanvasInputProcessor.jclass, "jm_onDownGameKeyEvent_1", HighScoresCanvasInputProcessor.jvm_onDownGameKeyEvent_1)

HighScoresCanvasInputProcessor.jvm_onUpGameKeyEvent_1 <- function(this, gameKeyEvent) {
        JR.sendSuper(HighScoresCanvasInputProcessor.jclass, this, "jm_onUpGameKeyEvent_1", gameKeyEvent)
        JR.send(this, "jm_update_0")
}
JR.defineMethod(HighScoresCanvasInputProcessor.jclass, "jm_onUpGameKeyEvent_1", HighScoresCanvasInputProcessor.jvm_onUpGameKeyEvent_1)

HighScoresCanvasInputProcessor.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(HighScoresCanvasInputProcessor.jclass, "jm_paint_1", HighScoresCanvasInputProcessor.jvm_paint_1)

HighScoresCanvasInputProcessor.jvm_getHighScoresCanvas_0 <- function(this) {
        return(this$highScoresCanvas)
}
JR.defineMethod(HighScoresCanvasInputProcessor.jclass, "jm_getHighScoresCanvas_0", HighScoresCanvasInputProcessor.jvm_getHighScoresCanvas_0)



