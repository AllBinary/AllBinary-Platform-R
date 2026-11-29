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

NextUnremoveableProcessor.jclass <- JR.newClass("NextUnremoveableProcessor", function() Processor.jclass, function() list(),
    list(updateMeasurementProcessor = NULL), FALSE)
NextUnremoveableProcessor.jclinitDone <- FALSE
NextUnremoveableProcessor.jclinit <- function() {
    if (!NextUnremoveableProcessor.jclinitDone) {
        NextUnremoveableProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NextUnremoveableProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

NextUnremoveableProcessor.jinit_1 <- function(this, updateMeasurementProcessor) {
    Processor.jinit_0(this)
    NextUnremoveableProcessor.jfields(this)
        this$updateMeasurementProcessor <- updateMeasurementProcessor
    invisible(this)
}
NextUnremoveableProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(NextUnremoveableProcessor.jclass); NextUnremoveableProcessor.jinit_1(this, jp1); this }

NextUnremoveableProcessor.jvm_process_0 <- function(this) {
        JR.send(this$updateMeasurementProcessor, "jm_setNextUnremoveableProcess_0")
}
JR.defineMethod(NextUnremoveableProcessor.jclass, "jm_process_0", NextUnremoveableProcessor.jvm_process_0)



