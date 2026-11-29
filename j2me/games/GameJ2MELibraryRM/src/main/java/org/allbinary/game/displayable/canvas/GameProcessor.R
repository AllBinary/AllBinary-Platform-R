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

GameProcessor.jclass <- JR.newClass("GameProcessor", function() Processor.jclass, function() list(),
    list(gameCanvas = NULL), FALSE)
GameProcessor.jclinitDone <- FALSE
GameProcessor.jclinit <- function() {
    if (!GameProcessor.jclinitDone) {
        GameProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

GameProcessor.jinit_1 <- function(this, gameCanvas) {
    Processor.jinit_0(this)
    GameProcessor.jfields(this)
        this$gameCanvas <- gameCanvas
    invisible(this)
}
GameProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(GameProcessor.jclass); GameProcessor.jinit_1(this, jp1); this }

GameProcessor.jvm_process_0 <- function(this) {
        JR.send(this$gameCanvas, "jm_processPlayingGame_0")
}
JR.defineMethod(GameProcessor.jclass, "jm_process_0", GameProcessor.jvm_process_0)



