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

ImageArrayRotationAnimation.jclass <- JR.newClass("ImageArrayRotationAnimation", function() ImageArrayBaseRotationAnimation.jclass, function() list(),
    list(expectedTotalFrames = 0), FALSE)
ImageArrayRotationAnimation.jclinitDone <- FALSE
ImageArrayRotationAnimation.jclinit <- function() {
    if (!ImageArrayRotationAnimation.jclinitDone) {
        ImageArrayRotationAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageArrayRotationAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

ImageArrayRotationAnimation.jinit_4 <- function(this, imageArray, angleInfo, totalAngle, animationBehavior) {
        ImageArrayBaseRotationAnimation.jinit_3(this, imageArray, angleInfo, animationBehavior)
        ImageArrayRotationAnimation.jfields(this)
        JR.send(this, "jm_initImageArray_3", imageArray, angleInfo, totalAngle)
    invisible(this)
}
ImageArrayRotationAnimation.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(ImageArrayRotationAnimation.jclass); ImageArrayRotationAnimation.jinit_4(this, jp1, jp2, jp3, jp4); this }

ImageArrayRotationAnimation.jm_createAnimation_2 <- function(anyType, animationBehavior) {
        imageRotationAnimationInfo <- anyType
        return(ImageArrayRotationAnimation.jnew_4(JR.send(imageRotationAnimationInfo, "jm_getImageArray_0"), JR.send(imageRotationAnimationInfo, "jm_getAngleInfoP_0"), JR.send(imageRotationAnimationInfo, "jm_getTotalAngle_0"), animationBehavior))
}

ImageArrayRotationAnimation.jvm_initImageArray_3 <- function(this, imageArray, angleInfo, totalAngle) {
        this$expectedTotalFrames <- JR.idiv(totalAngle, JR.send(JR.send(this$angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getAngleIncrement_0"))
        JR.send(this$angleInfo, "jm_adjustAngle_1", 0)
        if (this$expectedTotalFrames != JR.send(this, "jm_getSize_0")) {
            JR.throw(Exception.jnew_1("Wrong Number of Frames"))
        }
}
JR.defineMethod(ImageArrayRotationAnimation.jclass, "jm_initImageArray_3", ImageArrayRotationAnimation.jvm_initImageArray_3)

ImageArrayRotationAnimation.jvm_setImageArray_1 <- function(this, imageArray) {
        JR.sendSuper(ImageArrayRotationAnimation.jclass, this, "jm_setImageArray_1", imageArray)
        JR.send(this$angleInfo, "jm_adjustAngle_1", 0)
}
JR.defineMethod(ImageArrayRotationAnimation.jclass, "jm_setImageArray_1", ImageArrayRotationAnimation.jvm_setImageArray_1)



