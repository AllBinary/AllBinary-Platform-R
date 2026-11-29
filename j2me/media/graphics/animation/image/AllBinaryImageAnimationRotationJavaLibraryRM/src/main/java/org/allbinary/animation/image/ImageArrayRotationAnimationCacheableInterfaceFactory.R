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

ImageArrayRotationAnimationCacheableInterfaceFactory.jclass <- JR.newClass("ImageArrayRotationAnimationCacheableInterfaceFactory", function() JObject.jclass, function() list(CacheableInterfaceFactoryInterface.jclass),
    list(), FALSE)
ImageArrayRotationAnimationCacheableInterfaceFactory.jclinitDone <- FALSE
ImageArrayRotationAnimationCacheableInterfaceFactory.jclinit <- function() {
    if (!ImageArrayRotationAnimationCacheableInterfaceFactory.jclinitDone) {
        ImageArrayRotationAnimationCacheableInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageArrayRotationAnimationCacheableInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}
ImageArrayRotationAnimationCacheableInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ImageArrayRotationAnimationCacheableInterfaceFactory.jfields(this)
    invisible(this)
}
ImageArrayRotationAnimationCacheableInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(ImageArrayRotationAnimationCacheableInterfaceFactory.jclass); ImageArrayRotationAnimationCacheableInterfaceFactory.jinit_0(this); this }

ImageArrayRotationAnimationCacheableInterfaceFactory.jvm_getInstance_1 <- function(this, key) {
        return(ImageArrayRotationAnimationCacheable.jnew_2(key, AnimationBehavior.jm_getInstance_0()))
}
JR.defineMethod(ImageArrayRotationAnimationCacheableInterfaceFactory.jclass, "jm_getInstance_1", ImageArrayRotationAnimationCacheableInterfaceFactory.jvm_getInstance_1)



