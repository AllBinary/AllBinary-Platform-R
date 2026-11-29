# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.image.sprite

AnimationFactorySpriteScaleUtil.jclass <- JR.newClass("AnimationFactorySpriteScaleUtil", function() JObject.jclass, function() list(),
    list(imageCache = NULL, imageScaleUtil = NULL, openGLUtil = NULL, j2seMath = NULL, openGLESImageExclusionUtil = NULL), FALSE)
AnimationFactorySpriteScaleUtil.jcell_instance <- NULL
AnimationFactorySpriteScaleUtil.jclinitDone <- FALSE
AnimationFactorySpriteScaleUtil.jclinit <- function() {
    if (!AnimationFactorySpriteScaleUtil.jclinitDone) {
        AnimationFactorySpriteScaleUtil.jclinitDone <<- TRUE
        AnimationFactorySpriteScaleUtil.jcell_instance <<- AnimationFactorySpriteScaleUtil.jnew_0()
    }
    invisible(NULL)
}
AnimationFactorySpriteScaleUtil.jstatic_instance <- function() { AnimationFactorySpriteScaleUtil.jclinit(); AnimationFactorySpriteScaleUtil.jcell_instance }
AnimationFactorySpriteScaleUtil.jsetstatic_instance <- function(jvalue) { AnimationFactorySpriteScaleUtil.jclinit(); AnimationFactorySpriteScaleUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AnimationFactorySpriteScaleUtil.jfields <- function(this) {
    this$imageCache <- ImageCacheFactory.jm_getInstance_0()
    this$imageScaleUtil <- ImageScaleUtil.jm_getInstance_0()
    this$openGLUtil <- OpenGLUtil.jm_getInstance_0()
    this$j2seMath <- J2SEMath.jm_getInstance_0()
    this$openGLESImageExclusionUtil <- OpenGLESImageExclusionUtil.jm_getInstance_0()
    invisible(NULL)
}
AnimationFactorySpriteScaleUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AnimationFactorySpriteScaleUtil.jfields(this)
    invisible(this)
}
AnimationFactorySpriteScaleUtil.jnew_0 <- function() { this <- JR.newObject(AnimationFactorySpriteScaleUtil.jclass); AnimationFactorySpriteScaleUtil.jinit_0(this); this }

AnimationFactorySpriteScaleUtil.jm_getInstance_0 <- function() {
        return(AnimationFactorySpriteScaleUtil.jstatic_instance())
}

AnimationFactorySpriteScaleUtil.jvm_createImage_5 <- function(this, image, width, height, scaleWidth, scaleHeight) {
        spriteFactory <- SpriteFactory.jm_getInstance_0()
        sprite <- NULL
        scaledImage <- NULL
        if (scaleWidth != 0 && scaleHeight != 0) {
            scaleX <- (scaleWidth) / (width)
            scaleY <- (scaleHeight) / (height)
            if ((scaleX == 1.0 && scaleY == 1.0) || (scaleX == 0.0 || scaleY == 0.0)) {
                scaledImage <- JR.send(this$openGLUtil, "jm_addImage_1", image)
                sprite <- JR.send(spriteFactory, "jm_createSprite_3", scaledImage, width, height)
            } else {
                if (JR.send(this$openGLESImageExclusionUtil, "jm_isCustomScaling_1", image)) {
                    width2 <- JR.send(this$j2seMath, "jm_round_1", (scaleWidth) - 0.5)
                    height2 <- JR.send(this$j2seMath, "jm_round_1", (scaleHeight) - 0.5)
                    multiplesOf16Width <- JR.idiv(width2, 16)
                    by16Width <- JR.imul(multiplesOf16Width, 16)
                    scaleX <- (by16Width) / width
                    multiplesOf16Height <- JR.idiv(height2, 16)
                    by16Height <- JR.imul(multiplesOf16Height, 16)
                    scaleY <- (by16Height) / height
                    if (scaleWidth < width) {
                        scaleX <- scaleX * 2.35
                    }
                    if (scaleHeight < height) {
                        scaleY <- scaleY * 2.35
                    }
                }
                scaledImage <- JR.send(this$imageScaleUtil, "jm_createImage2_7", this$imageCache, image, scaleX, 1.0, scaleY, 1.0, TRUE)
                sprite <- JR.send(spriteFactory, "jm_createSprite_3", scaledImage, JR.d2i((width * scaleX)), JR.d2i((height * scaleY)))
            }
        } else {
            scaledImage <- JR.send(this$openGLUtil, "jm_addImage_1", image)
            sprite <- JR.send(spriteFactory, "jm_createSprite_3", scaledImage, width, height)
        }
        return(sprite)
}
JR.defineMethod(AnimationFactorySpriteScaleUtil.jclass, "jm_createImage_5", AnimationFactorySpriteScaleUtil.jvm_createImage_5)



