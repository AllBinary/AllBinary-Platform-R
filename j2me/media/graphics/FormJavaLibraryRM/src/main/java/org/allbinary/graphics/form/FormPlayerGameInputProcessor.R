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

FormPlayerGameInputProcessor.jclass <- JR.newClass("FormPlayerGameInputProcessor", function() Processor.jclass, function() list(),
    list(playerGameInputCompositeInterface = NULL), FALSE)
FormPlayerGameInputProcessor.jclinitDone <- FALSE
FormPlayerGameInputProcessor.jclinit <- function() {
    if (!FormPlayerGameInputProcessor.jclinitDone) {
        FormPlayerGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

FormPlayerGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

FormPlayerGameInputProcessor.jinit_1 <- function(this, playerGameInputCompositeInterface) {
    Processor.jinit_0(this)
    FormPlayerGameInputProcessor.jfields(this)
        this$playerGameInputCompositeInterface <- playerGameInputCompositeInterface
    invisible(this)
}
FormPlayerGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(FormPlayerGameInputProcessor.jclass); FormPlayerGameInputProcessor.jinit_1(this, jp1); this }

FormPlayerGameInputProcessor.jvm_process_0 <- function(this) {
        JR.send(JR.send(this$playerGameInputCompositeInterface, "jm_getPlayerGameInput_0"), "jm_update_0")
}
JR.defineMethod(FormPlayerGameInputProcessor.jclass, "jm_process_0", FormPlayerGameInputProcessor.jvm_process_0)



