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

ImageArrayRotationAnimationCacheable.jclass <- JR.newClass("ImageArrayRotationAnimationCacheable", function() AdjustedImageArrayRotationAnimation.jclass, function() list(CacheableInterface.jclass),
    list(), FALSE)
ImageArrayRotationAnimationCacheable.jclinitDone <- FALSE
ImageArrayRotationAnimationCacheable.jclinit <- function() {
    if (!ImageArrayRotationAnimationCacheable.jclinitDone) {
        ImageArrayRotationAnimationCacheable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageArrayRotationAnimationCacheable.jfields <- function(this) {
    invisible(NULL)
}

ImageArrayRotationAnimationCacheable.jinit_2 <- function(this, anyType, animationBehavior) {
        AdjustedImageArrayRotationAnimation.jinit_6(this, JR.send((anyType), "jm_getImageArray_0"), JR.send((anyType), "jm_getAngleInfoP_0"), JR.send((anyType), "jm_getTotalAngle_0"), JR.send((anyType), "jm_getDx_0"), JR.send((anyType), "jm_getDy_0"), animationBehavior)
        ImageArrayRotationAnimationCacheable.jfields(this)
    invisible(this)
}
ImageArrayRotationAnimationCacheable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(ImageArrayRotationAnimationCacheable.jclass); ImageArrayRotationAnimationCacheable.jinit_2(this, jp1, jp2); this }

ImageArrayRotationAnimationCacheable.jvm_getKey_0 <- function(this) {
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}
JR.defineMethod(ImageArrayRotationAnimationCacheable.jclass, "jm_getKey_0", ImageArrayRotationAnimationCacheable.jvm_getKey_0)

ImageArrayRotationAnimationCacheable.jvm_toString_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(ImageArrayRotationAnimationCacheable.jclass, "jm_toString_0", ImageArrayRotationAnimationCacheable.jvm_toString_0)



