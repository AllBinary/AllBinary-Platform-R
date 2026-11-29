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

EndLevelIntermissionProcessor.jclass <- JR.newClass("EndLevelIntermissionProcessor", function() Processor.jclass, function() list(),
    list(gameCanvas = NULL), FALSE)
EndLevelIntermissionProcessor.jclinitDone <- FALSE
EndLevelIntermissionProcessor.jclinit <- function() {
    if (!EndLevelIntermissionProcessor.jclinitDone) {
        EndLevelIntermissionProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EndLevelIntermissionProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

EndLevelIntermissionProcessor.jinit_1 <- function(this, gameCanvas) {
    Processor.jinit_0(this)
    EndLevelIntermissionProcessor.jfields(this)
        this$gameCanvas <- gameCanvas
    invisible(this)
}
EndLevelIntermissionProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(EndLevelIntermissionProcessor.jclass); EndLevelIntermissionProcessor.jinit_1(this, jp1); this }

EndLevelIntermissionProcessor.jvm_process_0 <- function(this) {
        JR.send(this$gameCanvas, "jm_processEndLevelIntermissionGameState_0")
}
JR.defineMethod(EndLevelIntermissionProcessor.jclass, "jm_process_0", EndLevelIntermissionProcessor.jvm_process_0)



