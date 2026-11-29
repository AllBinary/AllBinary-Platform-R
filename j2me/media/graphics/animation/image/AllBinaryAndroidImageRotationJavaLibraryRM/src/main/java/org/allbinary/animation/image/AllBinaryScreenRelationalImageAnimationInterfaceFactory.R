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

AllBinaryScreenRelationalImageAnimationInterfaceFactory.jclass <- JR.newClass("AllBinaryScreenRelationalImageAnimationInterfaceFactory", function() BaseImageAnimationFactory.jclass, function() list(),
    list(lastImage = NULL), FALSE)
AllBinaryScreenRelationalImageAnimationInterfaceFactory.jclinitDone <- FALSE
AllBinaryScreenRelationalImageAnimationInterfaceFactory.jclinit <- function() {
    if (!AllBinaryScreenRelationalImageAnimationInterfaceFactory.jclinitDone) {
        AllBinaryScreenRelationalImageAnimationInterfaceFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryScreenRelationalImageAnimationInterfaceFactory.jfields <- function(this) {
    this$lastImage <- NullImage.jstatic_NULL_IMAGE()
    invisible(NULL)
}

AllBinaryScreenRelationalImageAnimationInterfaceFactory.jinit_2 <- function(this, image, animationBehaviorFactory) {
        BaseImageAnimationFactory.jinit_7(this, image, PrimitiveIntUtil.jm_getArrayInstance_0(), 0, 0, 0, 0, animationBehaviorFactory)
        AllBinaryScreenRelationalImageAnimationInterfaceFactory.jfields(this)
        if (!JR.same(this$lastImage, NullImage.jstatic_NULL_IMAGE())) {
            androidImageInterface <- this$lastImage
            JR.send(JR.send(androidImageInterface, "jm_getBitmap_0"), "jm_recycle_0")
        }
        scale <- JR.send(ScreenRelationalUtil.jm_getInstance_0(), "jm_getScaleImage_1", image)
        this$lastImage <- JR.send(ImageScaleUtil.jm_getInstance_0(), "jm_createImage_5", GameFeatureImageCacheFactory.jm_getInstance_0(), JR.send(this, "jm_getImage_0"), scale, scale, FALSE)
    invisible(this)
}
AllBinaryScreenRelationalImageAnimationInterfaceFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AllBinaryScreenRelationalImageAnimationInterfaceFactory.jclass); AllBinaryScreenRelationalImageAnimationInterfaceFactory.jinit_2(this, jp1, jp2); this }

AllBinaryScreenRelationalImageAnimationInterfaceFactory.jvm_getInstance_1 <- function(this, instanceId) {
        return(ImageAnimation.jnew_2(this$lastImage, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(AllBinaryScreenRelationalImageAnimationInterfaceFactory.jclass, "jm_getInstance_1", AllBinaryScreenRelationalImageAnimationInterfaceFactory.jvm_getInstance_1)



