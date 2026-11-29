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
# package org.allbinary.animation.image.sprite

ImageCaptionIndexedAnimationFactory.jclass <- JR.newClass("ImageCaptionIndexedAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(animationFactoryImageScaleUtil = NULL, animationFactorySpriteScaleUtil = NULL, captionImage = NULL, spriteMovieImage = NULL, frameWidth = 0, frameHeight = 0, captionDx = 0, captionDy = 0, dx = 0, dy = 0, time = 0, soundInterface = NULL, scaleProperties = NULL, animationBehaviorFactory = NULL), FALSE)
ImageCaptionIndexedAnimationFactory.jclinitDone <- FALSE
ImageCaptionIndexedAnimationFactory.jclinit <- function() {
    if (!ImageCaptionIndexedAnimationFactory.jclinitDone) {
        ImageCaptionIndexedAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ImageCaptionIndexedAnimationFactory.jfields <- function(this) {
    this$animationFactoryImageScaleUtil <- AnimationFactoryImageScaleUtil.jm_getInstance_0()
    this$animationFactorySpriteScaleUtil <- AnimationFactorySpriteScaleUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$scaleProperties <- ScaleProperties.jstatic_instance()
    invisible(NULL)
    invisible(NULL)
}

ImageCaptionIndexedAnimationFactory.jinit_11 <- function(this, captionImage, spriteMovieImage, soundInterface, frameWidth, frameHeight, captionDx, captionDy, dx, dy, time, animationBehaviorFactory) {
    JObject.jinit_0(this)
    ImageCaptionIndexedAnimationFactory.jfields(this)
        if (JR.same(animationBehaviorFactory, AnimationBehaviorFactory.jm_getInstance_0())) {
            ForcedLogUtil.jm_log_2("Using default AnimationBehaviorFactory with IndexedAnimationFactory", this)
        }
        this$captionImage <- captionImage
        this$spriteMovieImage <- spriteMovieImage
        this$frameWidth <- frameWidth
        this$frameHeight <- frameHeight
        this$captionDx <- captionDx
        this$captionDy <- captionDy
        this$dx <- dx
        this$dy <- dy
        this$time <- time
        this$soundInterface <- soundInterface
        this$animationBehaviorFactory <- animationBehaviorFactory
    invisible(this)
}
ImageCaptionIndexedAnimationFactory.jnew_11 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10, jp11) { this <- JR.newObject(ImageCaptionIndexedAnimationFactory.jclass); ImageCaptionIndexedAnimationFactory.jinit_11(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10, jp11); this }

ImageCaptionIndexedAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        scaledImage <- JR.send(this$animationFactoryImageScaleUtil, "jm_createImage_5", this$captionImage, JR.send(this$captionImage, "jm_getWidth_0"), JR.send(this$captionImage, "jm_getHeight_0"), JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        animationInterface <- ImageAnimation.jnew_2(scaledImage, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0"))
        sprite <- JR.send(this$animationFactorySpriteScaleUtil, "jm_createImage_5", this$spriteMovieImage, this$frameWidth, this$frameHeight, JR.get(this$scaleProperties, "scaleWidth"), JR.get(this$scaleProperties, "scaleHeight"))
        movieIndexedAnimationInterface <- SpriteIndexedAnimation.jnew_4(sprite, this$spriteMovieImage, JR.get(BasicColorUtil.jm_getInstance_0(), "ZERO_ARRAY"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0"))
        player <- JR.send(this$soundInterface, "jm_getPlayerP_0")
        if (is.null(player)) {
            JR.throw(Exception.jnew_1("Sound Was not Initialized"))
        }
        return(CaptionIndexedAnimation.jnew_9(animationInterface, movieIndexedAnimationInterface, player, this$captionDx, this$captionDy, this$dx, this$dy, this$time, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0")))
}
JR.defineMethod(ImageCaptionIndexedAnimationFactory.jclass, "jm_getInstance_1", ImageCaptionIndexedAnimationFactory.jvm_getInstance_1)

ImageCaptionIndexedAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
        this$scaleProperties <- scaleProperties
}
JR.defineMethod(ImageCaptionIndexedAnimationFactory.jclass, "jm_setInitialScale_1", ImageCaptionIndexedAnimationFactory.jvm_setInitialScale_1)



