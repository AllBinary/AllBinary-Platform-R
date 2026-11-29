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

StartIntermissionProcessor.jclass <- JR.newClass("StartIntermissionProcessor", function() Processor.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, gameCanvas = NULL, WAIT = 0), FALSE)
StartIntermissionProcessor.jclinitDone <- FALSE
StartIntermissionProcessor.jclinit <- function() {
    if (!StartIntermissionProcessor.jclinitDone) {
        StartIntermissionProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StartIntermissionProcessor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    this$WAIT <- 5000
    invisible(NULL)
}

StartIntermissionProcessor.jinit_1 <- function(this, gameCanvas) {
    Processor.jinit_0(this)
    StartIntermissionProcessor.jfields(this)
        this$gameCanvas <- gameCanvas
    invisible(this)
}
StartIntermissionProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(StartIntermissionProcessor.jclass); StartIntermissionProcessor.jinit_1(this, jp1); this }

StartIntermissionProcessor.jvm_process_0 <- function(this) {
        if (JR.send(JR.send(JR.send(this$gameCanvas, "jm_getStartIntermissionInterface_0"), "jm_getTimeDelayHelper_0"), "jm_isElapsedTNT_1", this$WAIT)) {
            JR.send(this$logUtil, "jm_putF_3", "Intermission End", this, JR.get(this$commonStrings, "PROCESS"))
            JR.send(JR.send(this$gameCanvas, "jm_getStartIntermissionInterface_0"), "jm_setEnabled_1", FALSE)
        }
}
JR.defineMethod(StartIntermissionProcessor.jclass, "jm_process_0", StartIntermissionProcessor.jvm_process_0)



