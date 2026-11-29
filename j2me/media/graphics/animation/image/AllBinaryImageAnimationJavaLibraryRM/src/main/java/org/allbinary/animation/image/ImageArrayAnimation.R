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

ImageArrayAnimation.jclass <- JR.newClass("ImageArrayAnimation", function() IndexedAnimation.jclass, function() list(),
    list(imageArray = NULL, totalFrames = 0, circularIndexUtil = NULL, anchor = 0), FALSE)
ImageArrayAnimation.jclinitDone <- FALSE
ImageArrayAnimation.jclinit <- function() {
    if (!ImageArrayAnimation.jclinitDone) {
        ImageArrayAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageArrayAnimation.jfields <- function(this) {
    this$imageArray <- NullImage.jstatic_NULL_IMAGE_ARRAY()
    invisible(NULL)
    this$circularIndexUtil <- CircularIndexUtil.jstatic_NULL_CIRCULAR_INDEX_UTIL()
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

ImageArrayAnimation.jinit_2 <- function(this, imageArray, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        ImageArrayAnimation.jfields(this)
        JR.send(this, "jm_setImageArray_1", imageArray)
    invisible(this)
}
ImageArrayAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImageArrayAnimation.jclass); ImageArrayAnimation.jinit_2(this, jp1, jp2); this }

ImageArrayAnimation.jvm_getAnimationSize_0 <- function(this) {
        return(JR.send(this, "jm_getSize_0"))
}
JR.defineMethod(ImageArrayAnimation.jclass, "jm_getAnimationSize_0", ImageArrayAnimation.jvm_getAnimationSize_0)

ImageArrayAnimation.jvm_nextFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_next_0")
}
JR.defineMethod(ImageArrayAnimation.jclass, "jm_nextFrame_0", ImageArrayAnimation.jvm_nextFrame_0)

ImageArrayAnimation.jvm_previousFrame_0 <- function(this) {
        JR.send(this$circularIndexUtil, "jm_previous_0")
}
JR.defineMethod(ImageArrayAnimation.jclass, "jm_previousFrame_0", ImageArrayAnimation.jvm_previousFrame_0)

ImageArrayAnimation.jvm_setFrame_1 <- function(this, index) {
        JR.send(this$circularIndexUtil, "jm_setIndex_1", index)
}
JR.defineMethod(ImageArrayAnimation.jclass, "jm_setFrame_1", ImageArrayAnimation.jvm_setFrame_1)

ImageArrayAnimation.jvm_getFrame_0 <- function(this) {
        return(JR.send(this$circularIndexUtil, "jm_getIndex_0"))
}
JR.defineMethod(ImageArrayAnimation.jclass, "jm_getFrame_0", ImageArrayAnimation.jvm_getFrame_0)

ImageArrayAnimation.jvm_getSize_0 <- function(this) {
        return(this$totalFrames)
}
JR.defineMethod(ImageArrayAnimation.jclass, "jm_getSize_0", ImageArrayAnimation.jvm_getSize_0)

ImageArrayAnimation.jvm_setSequence_1 <- function(this, sequence) {
}
JR.defineMethod(ImageArrayAnimation.jclass, "jm_setSequence_1", ImageArrayAnimation.jvm_setSequence_1)

ImageArrayAnimation.jvm_getSequence_0 <- function(this) {
        return(PrimitiveIntUtil.jm_getArrayInstance_0())
}
JR.defineMethod(ImageArrayAnimation.jclass, "jm_getSequence_0", ImageArrayAnimation.jvm_getSequence_0)

ImageArrayAnimation.jvm_getImage_1 <- function(this, index) {
        return(JR.aget(this$imageArray, index))
}
JR.defineMethod(ImageArrayAnimation.jclass, "jm_getImage_1", ImageArrayAnimation.jvm_getImage_1)

ImageArrayAnimation.jvm_getImageArray_0 <- function(this) {
        return(this$imageArray)
}
JR.defineMethod(ImageArrayAnimation.jclass, "jm_getImageArray_0", ImageArrayAnimation.jvm_getImageArray_0)

ImageArrayAnimation.jvm_setImageArray_1 <- function(this, imageArray) {
        this$imageArray <- imageArray
        this$totalFrames <- JR.alength(imageArray)
        this$circularIndexUtil <- CircularIndexUtil.jm_createInstance_1(this$totalFrames)
}
JR.defineMethod(ImageArrayAnimation.jclass, "jm_setImageArray_1", ImageArrayAnimation.jvm_setImageArray_1)

ImageArrayAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(graphics, "jm_drawImage_4", JR.aget(this$imageArray, JR.send(this$circularIndexUtil, "jm_getIndex_0")), x, y, this$anchor)
}
JR.defineMethod(ImageArrayAnimation.jclass, "jm_paintXY_3", ImageArrayAnimation.jvm_paintXY_3)



