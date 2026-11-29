# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

AllBinaryPlatformImageRotationAnimationFactory.jclass <- JR.newClass("AllBinaryPlatformImageRotationAnimationFactory", function() AllBinaryAndroidImageRotationAnimationFactory.jclass, function() list(),
    list(), FALSE)
AllBinaryPlatformImageRotationAnimationFactory.jclinitDone <- FALSE
AllBinaryPlatformImageRotationAnimationFactory.jclinit <- function() {
    if (!AllBinaryPlatformImageRotationAnimationFactory.jclinitDone) {
        AllBinaryPlatformImageRotationAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryPlatformImageRotationAnimationFactory.jfields <- function(this) {
    invisible(NULL)
}

AllBinaryPlatformImageRotationAnimationFactory.jinit_6 <- function(this, image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation) {
        AllBinaryAndroidImageRotationAnimationFactory.jinit_6(this, image, width, height, angleIncrement, animationBehaviorFactory, resizeCanvasForRotation)
        AllBinaryPlatformImageRotationAnimationFactory.jfields(this)
    invisible(this)
}
AllBinaryPlatformImageRotationAnimationFactory.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(AllBinaryPlatformImageRotationAnimationFactory.jclass); AllBinaryPlatformImageRotationAnimationFactory.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }



