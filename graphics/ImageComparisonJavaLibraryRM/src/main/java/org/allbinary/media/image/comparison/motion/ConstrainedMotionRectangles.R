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

ConstrainedMotionRectangles.jclass <- JR.newClass("ConstrainedMotionRectangles", function() MotionRectangles.jclass, function() list(),
    list(logUtil = NULL, motionRectangleConstraintsInterface = NULL), FALSE)
ConstrainedMotionRectangles.jcell_NAME <- NULL
ConstrainedMotionRectangles.jclinitDone <- FALSE
ConstrainedMotionRectangles.jclinit <- function() {
    if (!ConstrainedMotionRectangles.jclinitDone) {
        ConstrainedMotionRectangles.jclinitDone <<- TRUE
        ConstrainedMotionRectangles.jcell_NAME <<- "constrainedMotionRectangles_"
    }
    invisible(NULL)
}
ConstrainedMotionRectangles.jstatic_NAME <- function() { ConstrainedMotionRectangles.jclinit(); ConstrainedMotionRectangles.jcell_NAME }
ConstrainedMotionRectangles.jsetstatic_NAME <- function(jvalue) { ConstrainedMotionRectangles.jclinit(); ConstrainedMotionRectangles.jcell_NAME <<- jvalue; invisible(jvalue) }

ConstrainedMotionRectangles.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

ConstrainedMotionRectangles.jinit_2 <- function(this, motionRectangleConstraintsInterface, motionRectangles) {
        MotionRectangles.jinit_2(this, ConstrainedMotionRectangles.jstatic_NAME(), JR.send(motionRectangles, "jm_getImageComparisonResult_0"))
        ConstrainedMotionRectangles.jfields(this)
        JR.send(this, "jm_setMotionRectangleConstraintsInterface_1", motionRectangleConstraintsInterface)
    invisible(this)
}
ConstrainedMotionRectangles.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ConstrainedMotionRectangles.jclass); ConstrainedMotionRectangles.jinit_2(this, jp1, jp2); this }

ConstrainedMotionRectangles.jvm_applyMotionRectangleConstraints_1 <- function(this, motionRectangles) {
        JR.send(this$logUtil, "jm_putF_3", JR.concat("Start - Size Before: ", JR.str(JR.send(JR.send(motionRectangles, "jm_getVector_0"), "jm_size_0"))), this, "applyMotionRectangleConstraints")
        bufferedImageArray <- JR.send(JR.send(motionRectangles, "jm_getImageComparisonResult_0"), "jm_getBufferedImages_0")
        bufferedImage <- JR.aget(bufferedImageArray, 1)
        vector <- BasicArrayListD.jnew_0()
        vector2 <- JR.send(motionRectangles, "jm_getVector_0")
        size <- JR.send(vector2, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            motionRectangle <- JR.send(vector2, "jm_get_1", index)
            rectangle <- JR.send(motionRectangle, "jm_getRectangle_0")
            isTooSmall <- JR.send(JR.send(this, "jm_getMotionRectangleConstraintsInterface_0"), "jm_isTooSmall_1", rectangle)
            if (isTooSmall) {
                { index <- JR.i32(index + 1); next }
            }
            isAreaTooSmall <- JR.send(JR.send(this, "jm_getMotionRectangleConstraintsInterface_0"), "jm_isAreaTooSmall_1", rectangle)
            if (isAreaTooSmall) {
                { index <- JR.i32(index + 1); next }
            }
            isTooBig <- JR.send(JR.send(this, "jm_getMotionRectangleConstraintsInterface_0"), "jm_isTooBig_1", rectangle)
            if (isTooBig) {
                { index <- JR.i32(index + 1); next }
            }
            isValid <- JR.send(JR.send(this, "jm_getMotionRectangleConstraintsInterface_0"), "jm_isValid_3", JR.send(JR.send(this, "jm_getImageComparisonResult_0"), "jm_getFrameTwo_0"), bufferedImage, JR.send(motionRectangle, "jm_getRectangle_0"))
            if (!isValid) {
                { index <- JR.i32(index + 1); next }
            }
            if (!isTooSmall && !isAreaTooSmall && !isTooBig && isValid) {
                JR.send(vector, "jm_add_1", motionRectangle)
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(this, "jm_setVector_1", vector)
}
JR.defineMethod(ConstrainedMotionRectangles.jclass, "jm_applyMotionRectangleConstraints_1", ConstrainedMotionRectangles.jvm_applyMotionRectangleConstraints_1)

ConstrainedMotionRectangles.jvm_getMotionRectangleConstraintsInterface_0 <- function(this) {
        return(this$motionRectangleConstraintsInterface)
}
JR.defineMethod(ConstrainedMotionRectangles.jclass, "jm_getMotionRectangleConstraintsInterface_0", ConstrainedMotionRectangles.jvm_getMotionRectangleConstraintsInterface_0)

ConstrainedMotionRectangles.jvm_setMotionRectangleConstraintsInterface_1 <- function(this, motionRectangleConstraintsInterface) {
        this$motionRectangleConstraintsInterface <- motionRectangleConstraintsInterface
}
JR.defineMethod(ConstrainedMotionRectangles.jclass, "jm_setMotionRectangleConstraintsInterface_1", ConstrainedMotionRectangles.jvm_setMotionRectangleConstraintsInterface_1)



