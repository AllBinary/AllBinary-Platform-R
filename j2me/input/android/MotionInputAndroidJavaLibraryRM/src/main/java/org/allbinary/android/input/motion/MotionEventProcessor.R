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

MotionEventProcessor.jclass <- JR.newClass("MotionEventProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
MotionEventProcessor.jclinitDone <- FALSE
MotionEventProcessor.jclinit <- function() {
    if (!MotionEventProcessor.jclinitDone) {
        MotionEventProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionEventProcessor.jfields <- function(this) {
    invisible(NULL)
}

MotionEventProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MotionEventProcessor.jfields(this)
    invisible(this)
}
MotionEventProcessor.jnew_0 <- function() { this <- JR.newObject(MotionEventProcessor.jclass); MotionEventProcessor.jinit_0(this); this }

MotionEventProcessor.jvm_process_1 <- function(this, motionEvent) {
}
JR.defineMethod(MotionEventProcessor.jclass, "jm_process_1", MotionEventProcessor.jvm_process_1)



