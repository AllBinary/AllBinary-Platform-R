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
# package org.allbinary.input.automation.module

MotionRectangleConstraints.jclass <- JR.newClass("MotionRectangleConstraints", function() JObject.jclass, function() list(MotionRectangleConstraintsInterface.jclass),
    list(minDimension = NULL, maxDimension = NULL, maxMotionRectangles = 0, minArea = 0), FALSE)
MotionRectangleConstraints.jclinitDone <- FALSE
MotionRectangleConstraints.jclinit <- function() {
    if (!MotionRectangleConstraints.jclinitDone) {
        MotionRectangleConstraints.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionRectangleConstraints.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MotionRectangleConstraints.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MotionRectangleConstraints.jfields(this)
    invisible(this)
}
MotionRectangleConstraints.jnew_0 <- function() { this <- JR.newObject(MotionRectangleConstraints.jclass); MotionRectangleConstraints.jinit_0(this); this }

MotionRectangleConstraints.jvm_getMinDimension_0 <- function(this) {
        return(this$minDimension)
}
JR.defineMethod(MotionRectangleConstraints.jclass, "jm_getMinDimension_0", MotionRectangleConstraints.jvm_getMinDimension_0)

MotionRectangleConstraints.jvm_getMaxDimension_0 <- function(this) {
        return(this$maxDimension)
}
JR.defineMethod(MotionRectangleConstraints.jclass, "jm_getMaxDimension_0", MotionRectangleConstraints.jvm_getMaxDimension_0)

MotionRectangleConstraints.jvm_isTooSmall_1 <- function(this, rectangle) {
        if (JR.get(rectangle, "width") < JR.get(JR.send(this, "jm_getMinDimension_0"), "width") || JR.get(rectangle, "height") < JR.get(JR.send(this, "jm_getMinDimension_0"), "height")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(MotionRectangleConstraints.jclass, "jm_isTooSmall_1", MotionRectangleConstraints.jvm_isTooSmall_1)

MotionRectangleConstraints.jvm_isAreaTooSmall_1 <- function(this, rectangle) {
        if (JR.imul(JR.get(rectangle, "width"), JR.get(rectangle, "height")) < JR.send(this, "jm_getMinArea_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(MotionRectangleConstraints.jclass, "jm_isAreaTooSmall_1", MotionRectangleConstraints.jvm_isAreaTooSmall_1)

MotionRectangleConstraints.jvm_isTooBig_1 <- function(this, rectangle) {
        if (JR.get(rectangle, "width") > JR.get(JR.send(this, "jm_getMaxDimension_0"), "width") || JR.get(rectangle, "height") > JR.get(JR.send(this, "jm_getMaxDimension_0"), "height")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(MotionRectangleConstraints.jclass, "jm_isTooBig_1", MotionRectangleConstraints.jvm_isTooBig_1)

MotionRectangleConstraints.jvm_isValid_3 <- function(this, frame, bufferedImage, rectangle) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(MotionRectangleConstraints.jclass, "jm_isValid_3", MotionRectangleConstraints.jvm_isValid_3)

MotionRectangleConstraints.jvm_setMinDimension_1 <- function(this, minDimension) {
        this$minDimension <- minDimension
}
JR.defineMethod(MotionRectangleConstraints.jclass, "jm_setMinDimension_1", MotionRectangleConstraints.jvm_setMinDimension_1)

MotionRectangleConstraints.jvm_setMaxDimension_1 <- function(this, maxDimension) {
        this$maxDimension <- maxDimension
}
JR.defineMethod(MotionRectangleConstraints.jclass, "jm_setMaxDimension_1", MotionRectangleConstraints.jvm_setMaxDimension_1)

MotionRectangleConstraints.jvm_getMaxMotionRectangles_0 <- function(this) {
        return(this$maxMotionRectangles)
}
JR.defineMethod(MotionRectangleConstraints.jclass, "jm_getMaxMotionRectangles_0", MotionRectangleConstraints.jvm_getMaxMotionRectangles_0)

MotionRectangleConstraints.jvm_setMaxMotionRectangles_1 <- function(this, maxMotionRectangles) {
        this$maxMotionRectangles <- maxMotionRectangles
}
JR.defineMethod(MotionRectangleConstraints.jclass, "jm_setMaxMotionRectangles_1", MotionRectangleConstraints.jvm_setMaxMotionRectangles_1)

MotionRectangleConstraints.jvm_getMinArea_0 <- function(this) {
        return(this$minArea)
}
JR.defineMethod(MotionRectangleConstraints.jclass, "jm_getMinArea_0", MotionRectangleConstraints.jvm_getMinArea_0)

MotionRectangleConstraints.jvm_setMinArea_1 <- function(this, minArea) {
        this$minArea <- minArea
}
JR.defineMethod(MotionRectangleConstraints.jclass, "jm_setMinArea_1", MotionRectangleConstraints.jvm_setMinArea_1)



