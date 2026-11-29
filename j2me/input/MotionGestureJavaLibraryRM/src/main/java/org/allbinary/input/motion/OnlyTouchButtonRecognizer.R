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

OnlyTouchButtonRecognizer.jclass <- JR.newClass("OnlyTouchButtonRecognizer", function() MotionRecognizer.jclass, function() list(),
    list(touchButtonRecognizer = NULL, touchButtonProcessing = FALSE), FALSE)
OnlyTouchButtonRecognizer.jclinitDone <- FALSE
OnlyTouchButtonRecognizer.jclinit <- function() {
    if (!OnlyTouchButtonRecognizer.jclinitDone) {
        OnlyTouchButtonRecognizer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OnlyTouchButtonRecognizer.jfields <- function(this) {
    invisible(NULL)
    this$touchButtonProcessing <- FALSE
    invisible(NULL)
}

OnlyTouchButtonRecognizer.jinit_0 <- function(this) {
    MotionRecognizer.jinit_0(this)
    OnlyTouchButtonRecognizer.jfields(this)
        this$touchButtonRecognizer <- TouchButtonRecognizer.jnew_0()
    invisible(this)
}
OnlyTouchButtonRecognizer.jnew_0 <- function() { this <- JR.newObject(OnlyTouchButtonRecognizer.jclass); OnlyTouchButtonRecognizer.jinit_0(this); this }

OnlyTouchButtonRecognizer.jvm_processStartMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
        if (JR.send(this$touchButtonRecognizer, "jm_pressTouchButtonInput_3", x, y, deviceId)) {
            this$touchButtonProcessing <- TRUE
        }
}
JR.defineMethod(OnlyTouchButtonRecognizer.jclass, "jm_processStartMotionEvent_4", OnlyTouchButtonRecognizer.jvm_processStartMotionEvent_4)

OnlyTouchButtonRecognizer.jvm_processEndMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
        if (this$touchButtonProcessing) {
            this$touchButtonProcessing <- FALSE
        }
        if (JR.send(this$touchButtonRecognizer, "jm_releaseTouchButtonInput_3", x, y, deviceId)) {
            return(invisible(NULL))
        }
}
JR.defineMethod(OnlyTouchButtonRecognizer.jclass, "jm_processEndMotionEvent_4", OnlyTouchButtonRecognizer.jvm_processEndMotionEvent_4)

OnlyTouchButtonRecognizer.jvm_processDraggedMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
        if (this$touchButtonProcessing) {
            JR.send(this$touchButtonRecognizer, "jm_pressTouchButtonInput_3", x, y, deviceId)
        }
}
JR.defineMethod(OnlyTouchButtonRecognizer.jclass, "jm_processDraggedMotionEvent_4", OnlyTouchButtonRecognizer.jvm_processDraggedMotionEvent_4)



