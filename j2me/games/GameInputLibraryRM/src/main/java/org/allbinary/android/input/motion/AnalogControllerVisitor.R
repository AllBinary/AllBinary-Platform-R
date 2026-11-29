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

AnalogControllerVisitor.jclass <- JR.newClass("AnalogControllerVisitor", function() JObject.jclass, function() list(),
    list(), FALSE)
AnalogControllerVisitor.jclinitDone <- FALSE
AnalogControllerVisitor.jclinit <- function() {
    if (!AnalogControllerVisitor.jclinitDone) {
        AnalogControllerVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AnalogControllerVisitor.jfields <- function(this) {
    invisible(NULL)
}
AnalogControllerVisitor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AnalogControllerVisitor.jfields(this)
    invisible(this)
}
AnalogControllerVisitor.jnew_0 <- function() { this <- JR.newObject(AnalogControllerVisitor.jclass); AnalogControllerVisitor.jinit_0(this); this }

AnalogControllerVisitor.jvm_process_2 <- function(this, allbinaryLayerManager, analogLocationInputProcessor) {
}
JR.defineMethod(AnalogControllerVisitor.jclass, "jm_process_2", AnalogControllerVisitor.jvm_process_2)



