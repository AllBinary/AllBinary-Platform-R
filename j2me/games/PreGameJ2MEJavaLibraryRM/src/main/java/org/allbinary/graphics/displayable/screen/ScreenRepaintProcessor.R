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
# package org.allbinary.graphics.displayable.screen

ScreenRepaintProcessor.jclass <- JR.newClass("ScreenRepaintProcessor", function() Processor.jclass, function() list(),
    list(displayable = NULL), FALSE)
ScreenRepaintProcessor.jclinitDone <- FALSE
ScreenRepaintProcessor.jclinit <- function() {
    if (!ScreenRepaintProcessor.jclinitDone) {
        ScreenRepaintProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScreenRepaintProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ScreenRepaintProcessor.jinit_1 <- function(this, displayable) {
    Processor.jinit_0(this)
    ScreenRepaintProcessor.jfields(this)
        this$displayable <- displayable
    invisible(this)
}
ScreenRepaintProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(ScreenRepaintProcessor.jclass); ScreenRepaintProcessor.jinit_1(this, jp1); this }

ScreenRepaintProcessor.jvm_process_0 <- function(this) {
        ScreenRepaintUtil.jm_repaint_1(this$displayable)
}
JR.defineMethod(ScreenRepaintProcessor.jclass, "jm_process_0", ScreenRepaintProcessor.jvm_process_0)



