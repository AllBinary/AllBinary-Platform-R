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

ImageAnimationSingletonInterfaceFactory.jclass <- JR.newClass("ImageAnimationSingletonInterfaceFactory", function() SingletonAnimationInterfaceFactory.jclass, function() list(),
    list(), FALSE)
ImageAnimationSingletonInterfaceFactory.jclinitDone <- FALSE
ImageAnimationSingletonInterfaceFactory.jclinit <- function() {
    if (!ImageAnimationSingletonInterfaceFactory.jclinitDone) {
        ImageAnimationSingletonInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageAnimationSingletonInterfaceFactory.jfields <- function(this) {
    invisible(NULL)
}

ImageAnimationSingletonInterfaceFactory.jinit_3 <- function(this, animationInterface, width, height) {
        SingletonAnimationInterfaceFactory.jinit_1(this, ImageAnimation.jnew_2(JR.send(AnimationFrameToImageUtil.jm_getInstance_0(), "jm_getInstanceWH_3", width, height, animationInterface), AnimationBehavior.jm_getInstance_0()))
        ImageAnimationSingletonInterfaceFactory.jfields(this)
    invisible(this)
}
ImageAnimationSingletonInterfaceFactory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(ImageAnimationSingletonInterfaceFactory.jclass); ImageAnimationSingletonInterfaceFactory.jinit_3(this, jp1, jp2, jp3); this }



