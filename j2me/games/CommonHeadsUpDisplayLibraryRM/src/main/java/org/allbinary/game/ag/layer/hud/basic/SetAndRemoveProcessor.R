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
# package org.allbinary.game.ag.layer.hud.basic

SetAndRemoveProcessor.jclass <- JR.newClass("SetAndRemoveProcessor", function() Processor.jclass, function() list(),
    list(updateMeasurementProcessor = NULL), FALSE)
SetAndRemoveProcessor.jclinitDone <- FALSE
SetAndRemoveProcessor.jclinit <- function() {
    if (!SetAndRemoveProcessor.jclinitDone) {
        SetAndRemoveProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SetAndRemoveProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SetAndRemoveProcessor.jinit_1 <- function(this, updateMeasurementProcessor) {
    Processor.jinit_0(this)
    SetAndRemoveProcessor.jfields(this)
        this$updateMeasurementProcessor <- updateMeasurementProcessor
    invisible(this)
}
SetAndRemoveProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SetAndRemoveProcessor.jclass); SetAndRemoveProcessor.jinit_1(this, jp1); this }

SetAndRemoveProcessor.jvm_process_0 <- function(this) {
        JR.send(this$updateMeasurementProcessor, "jm_setAndRemoveProcess_0")
}
JR.defineMethod(SetAndRemoveProcessor.jclass, "jm_process_0", SetAndRemoveProcessor.jvm_process_0)



