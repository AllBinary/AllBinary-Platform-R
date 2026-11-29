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
# package org.allbinary.graphics.form

VerticalFormProcessor.jclass <- JR.newClass("VerticalFormProcessor", function() Processor.jclass, function() list(),
    list(scrollCurrentSelectionForm = NULL), FALSE)
VerticalFormProcessor.jclinitDone <- FALSE
VerticalFormProcessor.jclinit <- function() {
    if (!VerticalFormProcessor.jclinitDone) {
        VerticalFormProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VerticalFormProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

VerticalFormProcessor.jinit_1 <- function(this, scrollCurrentSelectionForm) {
    Processor.jinit_0(this)
    VerticalFormProcessor.jfields(this)
        this$scrollCurrentSelectionForm <- scrollCurrentSelectionForm
    invisible(this)
}
VerticalFormProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(VerticalFormProcessor.jclass); VerticalFormProcessor.jinit_1(this, jp1); this }

VerticalFormProcessor.jvm_process_0 <- function(this) {
        JR.send(this$scrollCurrentSelectionForm, "jm_processVerticalForm_0")
        JR.set(this$scrollCurrentSelectionForm, "processor", Processor.jm_getInstance_0())
}
JR.defineMethod(VerticalFormProcessor.jclass, "jm_process_0", VerticalFormProcessor.jvm_process_0)



