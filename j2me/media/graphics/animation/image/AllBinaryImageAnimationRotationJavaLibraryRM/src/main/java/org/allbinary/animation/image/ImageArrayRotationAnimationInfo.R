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

ImageArrayRotationAnimationInfo.jclass <- JR.newClass("ImageArrayRotationAnimationInfo", function() JObject.jclass, function() list(),
    list(imageArray = NULL, angleIncrement = 0, totalAngle = 0, dx = 0, dy = 0), FALSE)
ImageArrayRotationAnimationInfo.jclinitDone <- FALSE
ImageArrayRotationAnimationInfo.jclinit <- function() {
    if (!ImageArrayRotationAnimationInfo.jclinitDone) {
        ImageArrayRotationAnimationInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageArrayRotationAnimationInfo.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ImageArrayRotationAnimationInfo.jinit_5 <- function(this, imageArray, angleIncrement, totalAngle, dx, dy) {
    JObject.jinit_0(this)
    ImageArrayRotationAnimationInfo.jfields(this)
        this$imageArray <- imageArray
        this$angleIncrement <- angleIncrement
        this$totalAngle <- totalAngle
        this$dx <- dx
        this$dy <- dy
    invisible(this)
}
ImageArrayRotationAnimationInfo.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(ImageArrayRotationAnimationInfo.jclass); ImageArrayRotationAnimationInfo.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

ImageArrayRotationAnimationInfo.jvm_setImageArray_1 <- function(this, imageArray) {
        this$imageArray <- imageArray
}
JR.defineMethod(ImageArrayRotationAnimationInfo.jclass, "jm_setImageArray_1", ImageArrayRotationAnimationInfo.jvm_setImageArray_1)

ImageArrayRotationAnimationInfo.jvm_getImageArray_0 <- function(this) {
        return(this$imageArray)
}
JR.defineMethod(ImageArrayRotationAnimationInfo.jclass, "jm_getImageArray_0", ImageArrayRotationAnimationInfo.jvm_getImageArray_0)

ImageArrayRotationAnimationInfo.jvm_getAngleInfoP_0 <- function(this) {
        return(AngleInfo.jm_getInstance_1(JR.i16(this$angleIncrement)))
}
JR.defineMethod(ImageArrayRotationAnimationInfo.jclass, "jm_getAngleInfoP_0", ImageArrayRotationAnimationInfo.jvm_getAngleInfoP_0)

ImageArrayRotationAnimationInfo.jvm_setTotalAngle_1 <- function(this, totalAngle) {
        this$totalAngle <- totalAngle
}
JR.defineMethod(ImageArrayRotationAnimationInfo.jclass, "jm_setTotalAngle_1", ImageArrayRotationAnimationInfo.jvm_setTotalAngle_1)

ImageArrayRotationAnimationInfo.jvm_getTotalAngle_0 <- function(this) {
        return(this$totalAngle)
}
JR.defineMethod(ImageArrayRotationAnimationInfo.jclass, "jm_getTotalAngle_0", ImageArrayRotationAnimationInfo.jvm_getTotalAngle_0)

ImageArrayRotationAnimationInfo.jvm_setDx_1 <- function(this, dx) {
        this$dx <- dx
}
JR.defineMethod(ImageArrayRotationAnimationInfo.jclass, "jm_setDx_1", ImageArrayRotationAnimationInfo.jvm_setDx_1)

ImageArrayRotationAnimationInfo.jvm_getDx_0 <- function(this) {
        return(this$dx)
}
JR.defineMethod(ImageArrayRotationAnimationInfo.jclass, "jm_getDx_0", ImageArrayRotationAnimationInfo.jvm_getDx_0)

ImageArrayRotationAnimationInfo.jvm_setDy_1 <- function(this, dy) {
        this$dy <- dy
}
JR.defineMethod(ImageArrayRotationAnimationInfo.jclass, "jm_setDy_1", ImageArrayRotationAnimationInfo.jvm_setDy_1)

ImageArrayRotationAnimationInfo.jvm_getDy_0 <- function(this) {
        return(this$dy)
}
JR.defineMethod(ImageArrayRotationAnimationInfo.jclass, "jm_getDy_0", ImageArrayRotationAnimationInfo.jvm_getDy_0)



