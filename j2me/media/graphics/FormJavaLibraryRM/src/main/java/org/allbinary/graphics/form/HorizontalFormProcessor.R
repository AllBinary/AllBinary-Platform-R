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

HorizontalFormProcessor.jclass <- JR.newClass("HorizontalFormProcessor", function() Processor.jclass, function() list(),
    list(scrollCurrentSelectionForm = NULL), FALSE)
HorizontalFormProcessor.jclinitDone <- FALSE
HorizontalFormProcessor.jclinit <- function() {
    if (!HorizontalFormProcessor.jclinitDone) {
        HorizontalFormProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HorizontalFormProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

HorizontalFormProcessor.jinit_1 <- function(this, scrollCurrentSelectionForm) {
    Processor.jinit_0(this)
    HorizontalFormProcessor.jfields(this)
        this$scrollCurrentSelectionForm <- scrollCurrentSelectionForm
    invisible(this)
}
HorizontalFormProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(HorizontalFormProcessor.jclass); HorizontalFormProcessor.jinit_1(this, jp1); this }

HorizontalFormProcessor.jvm_process_0 <- function(this) {
        JR.send(this$scrollCurrentSelectionForm, "jm_processHorizontalForm_0")
        JR.set(this$scrollCurrentSelectionForm, "processor", Processor.jm_getInstance_0())
}
JR.defineMethod(HorizontalFormProcessor.jclass, "jm_process_0", HorizontalFormProcessor.jvm_process_0)



