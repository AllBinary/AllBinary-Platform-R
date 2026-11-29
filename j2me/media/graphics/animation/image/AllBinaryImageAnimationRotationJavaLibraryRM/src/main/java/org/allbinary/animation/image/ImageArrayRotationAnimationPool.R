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

ImageArrayRotationAnimationPool.jclass <- JR.newClass("ImageArrayRotationAnimationPool", function() BasicArrayListResetablePool.jclass, function() list(),
    list(), FALSE)
ImageArrayRotationAnimationPool.jcell_IMAGE_ROTATION_ANIMATION_POOL <- NULL
ImageArrayRotationAnimationPool.jclinitDone <- FALSE
ImageArrayRotationAnimationPool.jclinit <- function() {
    if (!ImageArrayRotationAnimationPool.jclinitDone) {
        ImageArrayRotationAnimationPool.jclinitDone <<- TRUE
        ImageArrayRotationAnimationPool.jcell_IMAGE_ROTATION_ANIMATION_POOL <<- ImageArrayRotationAnimationPool.jnew_1(ImageArrayRotationAnimationCacheableInterfaceFactory.jnew_0())
    }
    invisible(NULL)
}
ImageArrayRotationAnimationPool.jstatic_IMAGE_ROTATION_ANIMATION_POOL <- function() { ImageArrayRotationAnimationPool.jclinit(); ImageArrayRotationAnimationPool.jcell_IMAGE_ROTATION_ANIMATION_POOL }
ImageArrayRotationAnimationPool.jsetstatic_IMAGE_ROTATION_ANIMATION_POOL <- function(jvalue) { ImageArrayRotationAnimationPool.jclinit(); ImageArrayRotationAnimationPool.jcell_IMAGE_ROTATION_ANIMATION_POOL <<- jvalue; invisible(jvalue) }

ImageArrayRotationAnimationPool.jfields <- function(this) {
    invisible(NULL)
}

ImageArrayRotationAnimationPool.jinit_1 <- function(this, cacheableInterfaceFactoryInterface) {
        BasicArrayListResetablePool.jinit_1(this, cacheableInterfaceFactoryInterface)
        ImageArrayRotationAnimationPool.jfields(this)
    invisible(this)
}
ImageArrayRotationAnimationPool.jnew_1 <- function(jp1) { this <- JR.newObject(ImageArrayRotationAnimationPool.jclass); ImageArrayRotationAnimationPool.jinit_1(this, jp1); this }

ImageArrayRotationAnimationPool.jm_getInstance_0 <- function() {
        return(ImageArrayRotationAnimationPool.jstatic_IMAGE_ROTATION_ANIMATION_POOL())
}

ImageArrayRotationAnimationPool.jvm_remove_1 <- function(this, key) {
        cacheableInterface <- JR.sendSuper(ImageArrayRotationAnimationPool.jclass, this, "jm_remove_1", key)
        allBinaryImageRotationAnimationInfo <- key
        imageArrayRotationAnimationCacheable <- (cacheableInterface)
        JR.send(imageArrayRotationAnimationCacheable, "jm_setImageArray_1", JR.send(allBinaryImageRotationAnimationInfo, "jm_getImageArray_0"))
        return(cacheableInterface)
}
JR.defineMethod(ImageArrayRotationAnimationPool.jclass, "jm_remove_1", ImageArrayRotationAnimationPool.jvm_remove_1)



