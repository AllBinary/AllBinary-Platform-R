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

TempHorizontalFormProcessor.jclass <- JR.newClass("TempHorizontalFormProcessor", function() Processor.jclass, function() list(),
    list(scrollCurrentSelectionForm = NULL), FALSE)
TempHorizontalFormProcessor.jclinitDone <- FALSE
TempHorizontalFormProcessor.jclinit <- function() {
    if (!TempHorizontalFormProcessor.jclinitDone) {
        TempHorizontalFormProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TempHorizontalFormProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

TempHorizontalFormProcessor.jinit_1 <- function(this, scrollCurrentSelectionForm) {
    Processor.jinit_0(this)
    TempHorizontalFormProcessor.jfields(this)
        this$scrollCurrentSelectionForm <- scrollCurrentSelectionForm
    invisible(this)
}
TempHorizontalFormProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(TempHorizontalFormProcessor.jclass); TempHorizontalFormProcessor.jinit_1(this, jp1); this }

TempHorizontalFormProcessor.jvm_process_0 <- function(this) {
        JR.send(this$scrollCurrentSelectionForm, "jm_processTempHorizontalForm_0")
        JR.set(this$scrollCurrentSelectionForm, "processor", Processor.jm_getInstance_0())
}
JR.defineMethod(TempHorizontalFormProcessor.jclass, "jm_process_0", TempHorizontalFormProcessor.jvm_process_0)



