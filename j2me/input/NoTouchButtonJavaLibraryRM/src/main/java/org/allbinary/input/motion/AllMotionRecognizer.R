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

AllMotionRecognizer.jclass <- JR.newClass("AllMotionRecognizer", function() JObject.jclass, function() list(),
    list(id = 0), FALSE)
AllMotionRecognizer.jcell_index <- 0
AllMotionRecognizer.jclinitDone <- FALSE
AllMotionRecognizer.jclinit <- function() {
    if (!AllMotionRecognizer.jclinitDone) {
        AllMotionRecognizer.jclinitDone <<- TRUE
        AllMotionRecognizer.jcell_index <<- 0
    }
    invisible(NULL)
}
AllMotionRecognizer.jstatic_index <- function() { AllMotionRecognizer.jclinit(); AllMotionRecognizer.jcell_index }
AllMotionRecognizer.jsetstatic_index <- function(jvalue) { AllMotionRecognizer.jclinit(); AllMotionRecognizer.jcell_index <<- jvalue; invisible(jvalue) }

AllMotionRecognizer.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AllMotionRecognizer.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllMotionRecognizer.jfields(this)
        this$id <- { jvalue <- AllMotionRecognizer.jstatic_index(); AllMotionRecognizer.jsetstatic_index(JR.i32(jvalue + 1)); jvalue }
    invisible(this)
}
AllMotionRecognizer.jnew_0 <- function() { this <- JR.newObject(AllMotionRecognizer.jclass); AllMotionRecognizer.jinit_0(this); this }

AllMotionRecognizer.jvm_processStartMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
}
JR.defineMethod(AllMotionRecognizer.jclass, "jm_processStartMotionEvent_4", AllMotionRecognizer.jvm_processStartMotionEvent_4)

AllMotionRecognizer.jvm_processEndMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
}
JR.defineMethod(AllMotionRecognizer.jclass, "jm_processEndMotionEvent_4", AllMotionRecognizer.jvm_processEndMotionEvent_4)

AllMotionRecognizer.jvm_processDraggedMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
}
JR.defineMethod(AllMotionRecognizer.jclass, "jm_processDraggedMotionEvent_4", AllMotionRecognizer.jvm_processDraggedMotionEvent_4)

AllMotionRecognizer.jvm_processMovedMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
}
JR.defineMethod(AllMotionRecognizer.jclass, "jm_processMovedMotionEvent_4", AllMotionRecognizer.jvm_processMovedMotionEvent_4)

AllMotionRecognizer.jvm_processScrolledMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
}
JR.defineMethod(AllMotionRecognizer.jclass, "jm_processScrolledMotionEvent_4", AllMotionRecognizer.jvm_processScrolledMotionEvent_4)

AllMotionRecognizer.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(AllMotionRecognizer.jclass, "jm_getId_0", AllMotionRecognizer.jvm_getId_0)



