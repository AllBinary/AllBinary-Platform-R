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

ImageArraySingletonAnimationInterfaceFactory.jclass <- JR.newClass("ImageArraySingletonAnimationInterfaceFactory", function() SingletonAnimationInterfaceFactory.jclass, function() list(),
    list(), FALSE)
ImageArraySingletonAnimationInterfaceFactory.jclinitDone <- FALSE
ImageArraySingletonAnimationInterfaceFactory.jclinit <- function() {
    if (!ImageArraySingletonAnimationInterfaceFactory.jclinitDone) {
        ImageArraySingletonAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageArraySingletonAnimationInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

ImageArraySingletonAnimationInterfaceFactory.jinit_1 <- function(this, imageArray) {
        SingletonAnimationInterfaceFactory.jinit_1(this, ImageArrayAnimation.jnew_2(imageArray, AnimationBehavior.jm_getInstance_0()))
        ImageArraySingletonAnimationInterfaceFactory.jfields(this)
    invisible(this)
}
ImageArraySingletonAnimationInterfaceFactory.jnew_1 <- function(jp1) { this <- JR.newObject(ImageArraySingletonAnimationInterfaceFactory.jclass); ImageArraySingletonAnimationInterfaceFactory.jinit_1(this, jp1); this }



