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

AllAnalogControllerVisitor.jclass <- JR.newClass("AllAnalogControllerVisitor", function() AnalogControllerVisitor.jclass, function() list(),
    list(), FALSE)
AllAnalogControllerVisitor.jclinitDone <- FALSE
AllAnalogControllerVisitor.jclinit <- function() {
    if (!AllAnalogControllerVisitor.jclinitDone) {
        AllAnalogControllerVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllAnalogControllerVisitor.jfields <- function(this) {
    invisible(NULL)
}
AllAnalogControllerVisitor.jinit_0 <- function(this) {
    AnalogControllerVisitor.jinit_0(this)
    AllAnalogControllerVisitor.jfields(this)
    invisible(this)
}
AllAnalogControllerVisitor.jnew_0 <- function() { this <- JR.newObject(AllAnalogControllerVisitor.jclass); AllAnalogControllerVisitor.jinit_0(this); this }

AllAnalogControllerVisitor.jvm_process_2 <- function(this, allbinaryLayerManager, analogLocationInputProcessor) {
        analogLocationInputList <- JR.send(AnalogLocationInputFactory.jm_getInstance_0(), "jm_getList_0")
        analogLocationInput <- NULL
        {
            index <- JR.i32(JR.send(analogLocationInputList, "jm_size_0") - 1)
            while (index >= 0) {
            analogLocationInput <- JR.send(analogLocationInputList, "jm_get_1", index)
            JR.send(analogLocationInputProcessor, "jm_process_2", allbinaryLayerManager, analogLocationInput)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(AllAnalogControllerVisitor.jclass, "jm_process_2", AllAnalogControllerVisitor.jvm_process_2)



