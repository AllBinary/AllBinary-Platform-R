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

GestureOnlyMotionRecognizer.jclass <- JR.newClass("GestureOnlyMotionRecognizer", function() MotionRecognizer.jclass, function() list(),
    list(motionGestureRecognizer = NULL, id = 0), FALSE)
GestureOnlyMotionRecognizer.jcell_index <- 0
GestureOnlyMotionRecognizer.jcell_pointCircularPool <- NULL
GestureOnlyMotionRecognizer.jclinitDone <- FALSE
GestureOnlyMotionRecognizer.jclinit <- function() {
    if (!GestureOnlyMotionRecognizer.jclinitDone) {
        GestureOnlyMotionRecognizer.jclinitDone <<- TRUE
        GestureOnlyMotionRecognizer.jcell_index <<- 0
        GestureOnlyMotionRecognizer.jcell_pointCircularPool <<- GPointCircularPool.jnew_1(40)
    }
    invisible(NULL)
}
GestureOnlyMotionRecognizer.jstatic_index <- function() { GestureOnlyMotionRecognizer.jclinit(); GestureOnlyMotionRecognizer.jcell_index }
GestureOnlyMotionRecognizer.jsetstatic_index <- function(jvalue) { GestureOnlyMotionRecognizer.jclinit(); GestureOnlyMotionRecognizer.jcell_index <<- jvalue; invisible(jvalue) }
GestureOnlyMotionRecognizer.jstatic_pointCircularPool <- function() { GestureOnlyMotionRecognizer.jclinit(); GestureOnlyMotionRecognizer.jcell_pointCircularPool }
GestureOnlyMotionRecognizer.jsetstatic_pointCircularPool <- function(jvalue) { GestureOnlyMotionRecognizer.jclinit(); GestureOnlyMotionRecognizer.jcell_pointCircularPool <<- jvalue; invisible(jvalue) }

GestureOnlyMotionRecognizer.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GestureOnlyMotionRecognizer.jinit_0 <- function(this) {
    MotionRecognizer.jinit_0(this)
    GestureOnlyMotionRecognizer.jfields(this)
        this$id <- { jvalue <- GestureOnlyMotionRecognizer.jstatic_index(); GestureOnlyMotionRecognizer.jsetstatic_index(JR.i32(jvalue + 1)); jvalue }
        this$motionGestureRecognizer <- MotionGestureRecognizer.jnew_1(this$id)
    invisible(this)
}
GestureOnlyMotionRecognizer.jnew_0 <- function() { this <- JR.newObject(GestureOnlyMotionRecognizer.jclass); GestureOnlyMotionRecognizer.jinit_0(this); this }

GestureOnlyMotionRecognizer.jvm_processStartMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
        point <- JR.send(GestureOnlyMotionRecognizer.jstatic_pointCircularPool(), "jm_getNextInstance_0")
        JR.send(point, "jm_setX_1", x)
        JR.send(point, "jm_setY_1", y)
        JR.send(this$motionGestureRecognizer, "jm_processPressedMotionEvent_3", point, deviceId, modifiers)
}
JR.defineMethod(GestureOnlyMotionRecognizer.jclass, "jm_processStartMotionEvent_4", GestureOnlyMotionRecognizer.jvm_processStartMotionEvent_4)

GestureOnlyMotionRecognizer.jvm_processEndMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
        point <- JR.send(GestureOnlyMotionRecognizer.jstatic_pointCircularPool(), "jm_getNextInstance_0")
        JR.send(point, "jm_setX_1", x)
        JR.send(point, "jm_setY_1", y)
        JR.send(this$motionGestureRecognizer, "jm_processReleasedMotionEvent_3", point, deviceId, modifiers)
}
JR.defineMethod(GestureOnlyMotionRecognizer.jclass, "jm_processEndMotionEvent_4", GestureOnlyMotionRecognizer.jvm_processEndMotionEvent_4)

GestureOnlyMotionRecognizer.jvm_processDraggedMotionEvent_4 <- function(this, x, y, deviceId, modifiers) {
        point <- JR.send(GestureOnlyMotionRecognizer.jstatic_pointCircularPool(), "jm_getNextInstance_0")
        JR.send(point, "jm_setX_1", x)
        JR.send(point, "jm_setY_1", y)
        JR.send(this$motionGestureRecognizer, "jm_processDraggedMotionEvent_3", point, deviceId, modifiers)
}
JR.defineMethod(GestureOnlyMotionRecognizer.jclass, "jm_processDraggedMotionEvent_4", GestureOnlyMotionRecognizer.jvm_processDraggedMotionEvent_4)



