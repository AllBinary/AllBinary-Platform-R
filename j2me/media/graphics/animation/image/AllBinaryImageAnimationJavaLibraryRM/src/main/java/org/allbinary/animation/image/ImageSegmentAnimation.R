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
# package org.allbinary.animation.image

ImageSegmentAnimation.jclass <- JR.newClass("ImageSegmentAnimation", function() ImageAnimation.jclass, function() list(),
    list(startX = 0, startY = 0, drawWidth = 0, drawHeight = 0, circularIndexUtil = NULL, sequenceArray = NULL), FALSE)
ImageSegmentAnimation.jclinitDone <- FALSE
ImageSegmentAnimation.jclinit <- function() {
    if (!ImageSegmentAnimation.jclinitDone) {
        ImageSegmentAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageSegmentAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageSegmentAnimation.jinit_3 <- function(this, image, sequenceArray, animationBehavior) {
        ImageAnimation.jinit_2(this, image, animationBehavior)
        ImageSegmentAnimation.jfields(this)
        this$startX <- 0
        this$startY <- 0
        this$drawWidth <- JR.send(JR.send(this, "jm_getImage_0"), "jm_getWidth_0")
        this$drawHeight <- JR.send(JR.send(this, "jm_getImage_0"), "jm_getHeight_0")
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(this$drawHeight)
        this$sequenceArray <- sequenceArray
    invisible(this)
}
ImageSegmentAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ImageSegmentAnimation.jclass); ImageSegmentAnimation.jinit_3(this, jp1, jp2, jp3); this }

ImageSegmentAnimation.jvm_nextFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_next_0")
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_nextFrame_0", ImageSegmentAnimation.jvm_nextFrame_0)

ImageSegmentAnimation.jvm_previousFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_previous_0")
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_previousFrame_0", ImageSegmentAnimation.jvm_previousFrame_0)

ImageSegmentAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.send(this$circularIndexUtil, "jm_setIndex_1", index)
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_setFrame_1", ImageSegmentAnimation.jvm_setFrame_1)

ImageSegmentAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(this$circularIndexUtil, "jm_getIndex_0"))
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_getFrame_0", ImageSegmentAnimation.jvm_getFrame_0)

ImageSegmentAnimation.jvm_getSize_0 <- function(this) {
        return(JR.send(this$circularIndexUtil, "jm_getSize_0"))
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_getSize_0", ImageSegmentAnimation.jvm_getSize_0)

ImageSegmentAnimation.jvm_setSequence_1 <- function(this, sequenceArray) {
        this$sequenceArray <- sequenceArray
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_setSequence_1", ImageSegmentAnimation.jvm_setSequence_1)

ImageSegmentAnimation.jvm_getSequence_0 <- function(this) {
        return(this$sequenceArray)
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_getSequence_0", ImageSegmentAnimation.jvm_getSequence_0)

ImageSegmentAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_paintXY_3", ImageSegmentAnimation.jvm_paintXY_3)

ImageSegmentAnimation.jvm_getStartX_0 <- function(this) {
        return(this$startX)
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_getStartX_0", ImageSegmentAnimation.jvm_getStartX_0)

ImageSegmentAnimation.jvm_setStartX_1 <- function(this, startX) {
        this$startX <- startX
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_setStartX_1", ImageSegmentAnimation.jvm_setStartX_1)

ImageSegmentAnimation.jvm_getStartY_0 <- function(this) {
        return(this$startY)
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_getStartY_0", ImageSegmentAnimation.jvm_getStartY_0)

ImageSegmentAnimation.jvm_setStartY_1 <- function(this, startY) {
        this$startY <- startY
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_setStartY_1", ImageSegmentAnimation.jvm_setStartY_1)

ImageSegmentAnimation.jvm_getDrawWidth_0 <- function(this) {
        return(this$drawWidth)
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_getDrawWidth_0", ImageSegmentAnimation.jvm_getDrawWidth_0)

ImageSegmentAnimation.jvm_setDrawWidth_1 <- function(this, drawWidth) {
        this$drawWidth <- drawWidth
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_setDrawWidth_1", ImageSegmentAnimation.jvm_setDrawWidth_1)

ImageSegmentAnimation.jvm_getDrawHeight_0 <- function(this) {
        return(this$drawHeight)
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_getDrawHeight_0", ImageSegmentAnimation.jvm_getDrawHeight_0)

ImageSegmentAnimation.jvm_setDrawHeight_1 <- function(this, drawHeight) {
        this$drawHeight <- drawHeight
}
JR.defineMethod(ImageSegmentAnimation.jclass, "jm_setDrawHeight_1", ImageSegmentAnimation.jvm_setDrawHeight_1)



