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
# package org.allbinary.android.input.motion

SingleAnalogControllerVisitor.jclass <- JR.newClass("SingleAnalogControllerVisitor", function() AnalogControllerVisitor.jclass, function() list(),
    list(playerInputId = 0), FALSE)
SingleAnalogControllerVisitor.jclinitDone <- FALSE
SingleAnalogControllerVisitor.jclinit <- function() {
    if (!SingleAnalogControllerVisitor.jclinitDone) {
        SingleAnalogControllerVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SingleAnalogControllerVisitor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SingleAnalogControllerVisitor.jinit_1 <- function(this, playerInputId) {
    AnalogControllerVisitor.jinit_0(this)
    SingleAnalogControllerVisitor.jfields(this)
        this$playerInputId <- playerInputId
    invisible(this)
}
SingleAnalogControllerVisitor.jnew_1 <- function(jp1) { this <- JR.newObject(SingleAnalogControllerVisitor.jclass); SingleAnalogControllerVisitor.jinit_1(this, jp1); this }

SingleAnalogControllerVisitor.jvm_process_2 <- function(this, allbinaryLayerManager, analogLocationInputProcessor) {
        analogLocationInput <- JR.send(AnalogLocationInputFactory.jm_getInstance_0(), "jm_getInstanceForPlayer_1", this$playerInputId)
        JR.send(analogLocationInputProcessor, "jm_process_2", allbinaryLayerManager, analogLocationInput)
}
JR.defineMethod(SingleAnalogControllerVisitor.jclass, "jm_process_2", SingleAnalogControllerVisitor.jvm_process_2)



