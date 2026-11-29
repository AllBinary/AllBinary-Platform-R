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
# package org.allbinary.input.motion.gesture.observer

MotionGestureEvent.jclass <- JR.newClass("MotionGestureEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(motionGesture = NULL, id = 0, previousPoint = NULL, currentPoint = NULL, commonLabels = NULL), FALSE)
MotionGestureEvent.jcell_PREVIOUS <- NULL
MotionGestureEvent.jcell_HASHCODE <- NULL
MotionGestureEvent.jclinitDone <- FALSE
MotionGestureEvent.jclinit <- function() {
    if (!MotionGestureEvent.jclinitDone) {
        MotionGestureEvent.jclinitDone <<- TRUE
        MotionGestureEvent.jcell_PREVIOUS <<- " Previous: "
        MotionGestureEvent.jcell_HASHCODE <<- " hashcode: "
    }
    invisible(NULL)
}
MotionGestureEvent.jstatic_PREVIOUS <- function() { MotionGestureEvent.jclinit(); MotionGestureEvent.jcell_PREVIOUS }
MotionGestureEvent.jsetstatic_PREVIOUS <- function(jvalue) { MotionGestureEvent.jclinit(); MotionGestureEvent.jcell_PREVIOUS <<- jvalue; invisible(jvalue) }
MotionGestureEvent.jstatic_HASHCODE <- function() { MotionGestureEvent.jclinit(); MotionGestureEvent.jcell_HASHCODE }
MotionGestureEvent.jsetstatic_HASHCODE <- function(jvalue) { MotionGestureEvent.jclinit(); MotionGestureEvent.jcell_HASHCODE <<- jvalue; invisible(jvalue) }

MotionGestureEvent.jfields <- function(this) {
    this$motionGesture <- JR.get(TouchMotionGestureFactory.jm_getInstance_0(), "NO_MOTION")
    invisible(NULL)
    this$previousPoint <- JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO")
    this$currentPoint <- JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO")
    this$commonLabels <- CommonLabels.jm_getInstance_0()
    invisible(NULL)
}

MotionGestureEvent.jinit_3 <- function(this, source, id, motionGesture) {
        AllBinaryEventObject.jinit_1(this, source)
        MotionGestureEvent.jfields(this)
        this$id <- id
        JR.send(this, "jm_setMotionGesture_1", motionGesture)
    invisible(this)
}
MotionGestureEvent.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(MotionGestureEvent.jclass); MotionGestureEvent.jinit_3(this, jp1, jp2, jp3); this }

MotionGestureEvent.jvm_getMotionGesture_0 <- function(this) {
        return(this$motionGesture)
}
JR.defineMethod(MotionGestureEvent.jclass, "jm_getMotionGesture_0", MotionGestureEvent.jvm_getMotionGesture_0)

MotionGestureEvent.jvm_setMotionGesture_1 <- function(this, motionGesture) {
        this$motionGesture <- motionGesture
}
JR.defineMethod(MotionGestureEvent.jclass, "jm_setMotionGesture_1", MotionGestureEvent.jvm_setMotionGesture_1)

MotionGestureEvent.jvm_getPreviousPoint_0 <- function(this) {
        return(this$previousPoint)
}
JR.defineMethod(MotionGestureEvent.jclass, "jm_getPreviousPoint_0", MotionGestureEvent.jvm_getPreviousPoint_0)

MotionGestureEvent.jvm_setPreviousPoint_1 <- function(this, previousPoint) {
        this$previousPoint <- previousPoint
}
JR.defineMethod(MotionGestureEvent.jclass, "jm_setPreviousPoint_1", MotionGestureEvent.jvm_setPreviousPoint_1)

MotionGestureEvent.jvm_getCurrentPoint_0 <- function(this) {
        return(this$currentPoint)
}
JR.defineMethod(MotionGestureEvent.jclass, "jm_getCurrentPoint_0", MotionGestureEvent.jvm_getCurrentPoint_0)

MotionGestureEvent.jvm_setCurrentPoint_1 <- function(this, currentPoint) {
        this$currentPoint <- currentPoint
}
JR.defineMethod(MotionGestureEvent.jclass, "jm_setCurrentPoint_1", MotionGestureEvent.jvm_setCurrentPoint_1)

MotionGestureEvent.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        stringUtil <- StringUtil.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", this$motionGesture))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonLabels, "CURRENT"))
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", this$currentPoint))
        JR.send(stringBuffer, "jm_append_1", MotionGestureEvent.jstatic_PREVIOUS())
        JR.send(stringBuffer, "jm_append_1", JR.send(stringUtil, "jm_toString_1", this$previousPoint))
        JR.send(stringBuffer, "jm_append_1", MotionGestureEvent.jstatic_HASHCODE())
        JR.send(stringBuffer, "jm_appendint_1", JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", this))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(MotionGestureEvent.jclass, "jm_toString_0", MotionGestureEvent.jvm_toString_0)

MotionGestureEvent.jvm_getId_0 <- function(this) {
        return(this$id)
}
JR.defineMethod(MotionGestureEvent.jclass, "jm_getId_0", MotionGestureEvent.jvm_getId_0)



