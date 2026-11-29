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
# package org.allbinary.media.image.comparison.motion

MotionRectangle.jclass <- JR.newClass("MotionRectangle", function() JObject.jclass, function() list(Cloneable.jclass),
    list(rectangle = NULL, pixelDeltaVector = NULL), FALSE)
MotionRectangle.jclinitDone <- FALSE
MotionRectangle.jclinit <- function() {
    if (!MotionRectangle.jclinitDone) {
        MotionRectangle.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MotionRectangle.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MotionRectangle.jinit_1 <- function(this, rectangle) {
    JObject.jinit_0(this)
    MotionRectangle.jfields(this)
        JR.send(this, "jm_setRectangle_1", rectangle)
        JR.send(this, "jm_setPixelDeltaVector_1", BasicArrayListD.jnew_0())
    invisible(this)
}
MotionRectangle.jnew_1 <- function(jp1) { this <- JR.newObject(MotionRectangle.jclass); MotionRectangle.jinit_1(this, jp1); this }

MotionRectangle.jvm_getRectangle_0 <- function(this) {
        return(this$rectangle)
}
JR.defineMethod(MotionRectangle.jclass, "jm_getRectangle_0", MotionRectangle.jvm_getRectangle_0)

MotionRectangle.jvm_setRectangle_1 <- function(this, rectangle) {
        this$rectangle <- rectangle
}
JR.defineMethod(MotionRectangle.jclass, "jm_setRectangle_1", MotionRectangle.jvm_setRectangle_1)

MotionRectangle.jvm_getPixelDeltaVector_0 <- function(this) {
        return(this$pixelDeltaVector)
}
JR.defineMethod(MotionRectangle.jclass, "jm_getPixelDeltaVector_0", MotionRectangle.jvm_getPixelDeltaVector_0)

MotionRectangle.jvm_setPixelDeltaVector_1 <- function(this, pixelDeltaVector) {
        this$pixelDeltaVector <- pixelDeltaVector
}
JR.defineMethod(MotionRectangle.jclass, "jm_setPixelDeltaVector_1", MotionRectangle.jvm_setPixelDeltaVector_1)

MotionRectangle.jvm_clone_0 <- function(this) {
        motionRectangle <- MotionRectangle.jnew_1(JR.send(JR.send(this, "jm_getRectangle_0"), "jm_clone_0"))
        JR.send(motionRectangle, "jm_setPixelDeltaVector_1", JR.send(JR.send(this, "jm_getPixelDeltaVector_0"), "jm_clone_0"))
        return(motionRectangle)
}
JR.defineMethod(MotionRectangle.jclass, "jm_clone_0", MotionRectangle.jvm_clone_0)



