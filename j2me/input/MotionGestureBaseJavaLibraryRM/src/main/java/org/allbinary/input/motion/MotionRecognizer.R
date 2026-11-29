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
# package org.allbinary.input.motion

MotionRecognizer.jclass <- JR.newClass("MotionRecognizer", function() JObject.jclass, function() list(),
    list(), FALSE)
MotionRecognizer.jclinitDone <- FALSE
MotionRecognizer.jclinit <- function() {
    if (!MotionRecognizer.jclinitDone) {
        MotionRecognizer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionRecognizer.jfields <- function(this) {
    invisible(NULL)
}
MotionRecognizer.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MotionRecognizer.jfields(this)
    invisible(this)
}
MotionRecognizer.jnew_0 <- function() { this <- JR.newObject(MotionRecognizer.jclass); MotionRecognizer.jinit_0(this); this }

MotionRecognizer.jvm_processStartMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
}
JR.defineMethod(MotionRecognizer.jclass, "jm_processStartMotionEvent_4", MotionRecognizer.jvm_processStartMotionEvent_4)

MotionRecognizer.jvm_processEndMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
}
JR.defineMethod(MotionRecognizer.jclass, "jm_processEndMotionEvent_4", MotionRecognizer.jvm_processEndMotionEvent_4)

MotionRecognizer.jvm_processDraggedMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
}
JR.defineMethod(MotionRecognizer.jclass, "jm_processDraggedMotionEvent_4", MotionRecognizer.jvm_processDraggedMotionEvent_4)



