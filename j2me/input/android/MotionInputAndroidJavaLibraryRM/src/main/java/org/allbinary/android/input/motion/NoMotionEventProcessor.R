#
# AllBinary Open License Version 1
# Copyright (c) 2009 AllBinary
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

NoMotionEventProcessor.jclass <- JR.newClass("NoMotionEventProcessor", function() MotionEventProcessor.jclass, function() list(),
    list(), FALSE)
NoMotionEventProcessor.jcell_SINGLETON <- NULL
NoMotionEventProcessor.jclinitDone <- FALSE
NoMotionEventProcessor.jclinit <- function() {
    if (!NoMotionEventProcessor.jclinitDone) {
        NoMotionEventProcessor.jclinitDone <<- TRUE
        NoMotionEventProcessor.jcell_SINGLETON <<- MotionEventProcessor.jnew_0()
    }
    invisible(NULL)
}
NoMotionEventProcessor.jstatic_SINGLETON <- function() { NoMotionEventProcessor.jclinit(); NoMotionEventProcessor.jcell_SINGLETON }
NoMotionEventProcessor.jsetstatic_SINGLETON <- function(jvalue) { NoMotionEventProcessor.jclinit(); NoMotionEventProcessor.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NoMotionEventProcessor.jfields <- function(this) {
    invisible(NULL)
}
NoMotionEventProcessor.jinit_0 <- function(this) {
    MotionEventProcessor.jinit_0(this)
    NoMotionEventProcessor.jfields(this)
    invisible(this)
}
NoMotionEventProcessor.jnew_0 <- function() { this <- JR.newObject(NoMotionEventProcessor.jclass); NoMotionEventProcessor.jinit_0(this); this }

NoMotionEventProcessor.jm_getInstance_0 <- function() {
        return(NoMotionEventProcessor.jstatic_SINGLETON())
}



