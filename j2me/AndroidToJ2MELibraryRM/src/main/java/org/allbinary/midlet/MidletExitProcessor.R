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
# package org.allbinary.midlet

MidletExitProcessor.jclass <- JR.newClass("MidletExitProcessor", function() Processor.jclass, function() list(),
    list(midlet = NULL), FALSE)
MidletExitProcessor.jclinitDone <- FALSE
MidletExitProcessor.jclinit <- function() {
    if (!MidletExitProcessor.jclinitDone) {
        MidletExitProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MidletExitProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

MidletExitProcessor.jinit_1 <- function(this, midlet) {
    Processor.jinit_0(this)
    MidletExitProcessor.jfields(this)
        this$midlet <- midlet
    invisible(this)
}
MidletExitProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(MidletExitProcessor.jclass); MidletExitProcessor.jinit_1(this, jp1); this }

MidletExitProcessor.jvm_process_0 <- function(this) {
        JR.send(this$midlet, "jm_exit_0")
}
JR.defineMethod(MidletExitProcessor.jclass, "jm_process_0", MidletExitProcessor.jvm_process_0)



