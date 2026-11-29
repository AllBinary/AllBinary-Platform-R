#
# AllBinary Open License Version 1
# Copyright (c) 2026 AllBinary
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

InitGameProcessor.jclass <- JR.newClass("InitGameProcessor", function() Processor.jclass, function() list(),
    list(gameCanvas = NULL), FALSE)
InitGameProcessor.jclinitDone <- FALSE
InitGameProcessor.jclinit <- function() {
    if (!InitGameProcessor.jclinitDone) {
        InitGameProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InitGameProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

InitGameProcessor.jinit_1 <- function(this, gameCanvas) {
    Processor.jinit_0(this)
    InitGameProcessor.jfields(this)
        this$gameCanvas <- gameCanvas
    invisible(this)
}
InitGameProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(InitGameProcessor.jclass); InitGameProcessor.jinit_1(this, jp1); this }

InitGameProcessor.jvm_process_0 <- function(this) {
        if (JR.send(ProgressCanvasFactory.jm_getInstance_0(), "jm_isInGame_0")) {
            JR.send(this$gameCanvas, "jm_setProcessGameProcessorInit_0")
        }
}
JR.defineMethod(InitGameProcessor.jclass, "jm_process_0", InitGameProcessor.jvm_process_0)



