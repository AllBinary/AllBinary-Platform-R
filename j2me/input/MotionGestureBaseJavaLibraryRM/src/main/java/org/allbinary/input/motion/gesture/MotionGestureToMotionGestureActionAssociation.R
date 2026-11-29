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
# package org.allbinary.input.motion.gesture

MotionGestureToMotionGestureActionAssociation.jclass <- JR.newClass("MotionGestureToMotionGestureActionAssociation", function() JObject.jclass, function() list(),
    list(list = NULL, motionGestureAction = NULL), FALSE)
MotionGestureToMotionGestureActionAssociation.jclinitDone <- FALSE
MotionGestureToMotionGestureActionAssociation.jclinit <- function() {
    if (!MotionGestureToMotionGestureActionAssociation.jclinitDone) {
        MotionGestureToMotionGestureActionAssociation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionGestureToMotionGestureActionAssociation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MotionGestureToMotionGestureActionAssociation.jinit_2 <- function(this, list, commandAction) {
    JObject.jinit_0(this)
    MotionGestureToMotionGestureActionAssociation.jfields(this)
        this$list <- list
        this$motionGestureAction <- commandAction
    invisible(this)
}
MotionGestureToMotionGestureActionAssociation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MotionGestureToMotionGestureActionAssociation.jclass); MotionGestureToMotionGestureActionAssociation.jinit_2(this, jp1, jp2); this }

MotionGestureToMotionGestureActionAssociation.jvm_getMotionGesture_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(MotionGestureToMotionGestureActionAssociation.jclass, "jm_getMotionGesture_0", MotionGestureToMotionGestureActionAssociation.jvm_getMotionGesture_0)

MotionGestureToMotionGestureActionAssociation.jvm_setMotionGestures_1 <- function(this, list) {
        this$list <- list
}
JR.defineMethod(MotionGestureToMotionGestureActionAssociation.jclass, "jm_setMotionGestures_1", MotionGestureToMotionGestureActionAssociation.jvm_setMotionGestures_1)

MotionGestureToMotionGestureActionAssociation.jvm_getCommandAction_0 <- function(this) {
        return(this$motionGestureAction)
}
JR.defineMethod(MotionGestureToMotionGestureActionAssociation.jclass, "jm_getCommandAction_0", MotionGestureToMotionGestureActionAssociation.jvm_getCommandAction_0)

MotionGestureToMotionGestureActionAssociation.jvm_setMotionGestureAction_1 <- function(this, commandAction) {
        this$motionGestureAction <- commandAction
}
JR.defineMethod(MotionGestureToMotionGestureActionAssociation.jclass, "jm_setMotionGestureAction_1", MotionGestureToMotionGestureActionAssociation.jvm_setMotionGestureAction_1)

MotionGestureToMotionGestureActionAssociation.jvm_isMotionGestureArrayEquals_1 <- function(this, aList) {
        size <- JR.send(aList, "jm_size_0")
        if (JR.send(this$list, "jm_size_0") != size) {
            return(FALSE)
        }
        {
            i <- JR.i32(size - 1)
            while (i >= 0) {
            if (!JR.same(JR.aget(JR.get(aList, "objectArray"), i), JR.aget(JR.get(this$list, "objectArray"), i))) {
                return(FALSE)
            }
                i <- JR.i32(i - 1)
            }
        }
        return(TRUE)
}
JR.defineMethod(MotionGestureToMotionGestureActionAssociation.jclass, "jm_isMotionGestureArrayEquals_1", MotionGestureToMotionGestureActionAssociation.jvm_isMotionGestureArrayEquals_1)



