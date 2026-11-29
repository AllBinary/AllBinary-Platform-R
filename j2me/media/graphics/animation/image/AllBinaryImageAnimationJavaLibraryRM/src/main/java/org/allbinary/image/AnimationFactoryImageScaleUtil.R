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
# package org.allbinary.image

AnimationFactoryImageScaleUtil.jclass <- JR.newClass("AnimationFactoryImageScaleUtil", function() JObject.jclass, function() list(),
    list(imageScaleUtil = NULL), FALSE)
AnimationFactoryImageScaleUtil.jcell_instance <- NULL
AnimationFactoryImageScaleUtil.jclinitDone <- FALSE
AnimationFactoryImageScaleUtil.jclinit <- function() {
    if (!AnimationFactoryImageScaleUtil.jclinitDone) {
        AnimationFactoryImageScaleUtil.jclinitDone <<- TRUE
        AnimationFactoryImageScaleUtil.jcell_instance <<- AnimationFactoryImageScaleUtil.jnew_0()
    }
    invisible(NULL)
}
AnimationFactoryImageScaleUtil.jstatic_instance <- function() { AnimationFactoryImageScaleUtil.jclinit(); AnimationFactoryImageScaleUtil.jcell_instance }
AnimationFactoryImageScaleUtil.jsetstatic_instance <- function(jvalue) { AnimationFactoryImageScaleUtil.jclinit(); AnimationFactoryImageScaleUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AnimationFactoryImageScaleUtil.jfields <- function(this) {
    this$imageScaleUtil <- ImageJ2MEScaleUtil.jm_getInstance_0()
    invisible(NULL)
}
AnimationFactoryImageScaleUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AnimationFactoryImageScaleUtil.jfields(this)
    invisible(this)
}
AnimationFactoryImageScaleUtil.jnew_0 <- function() { this <- JR.newObject(AnimationFactoryImageScaleUtil.jclass); AnimationFactoryImageScaleUtil.jinit_0(this); this }

AnimationFactoryImageScaleUtil.jm_getInstance_0 <- function() {
        return(AnimationFactoryImageScaleUtil.jstatic_instance())
}

AnimationFactoryImageScaleUtil.jvm_createImage_5 <- function(this, image, width, height, scaleWidth, scaleHeight) {
        scaledImage <- NULL
        if (scaleWidth != 0 && scaleHeight != 0) {
            scaleX <- (scaleWidth) / (width)
            scaleY <- (scaleHeight) / (height)
            if ((scaleX == 1.0 && scaleY == 1.0) || (scaleX == 0.0 || scaleY == 0.0)) {
                scaledImage <- image
            } else {
                scaledWidth <- JR.d2i((scaleX * width))
                scaledHeight <- JR.d2i((scaleY * height))
                scaledImage <- JR.send(this$imageScaleUtil, "jm_scale_3", image, scaledWidth, scaledHeight)
            }
        } else {
            scaledImage <- image
        }
        return(scaledImage)
}
JR.defineMethod(AnimationFactoryImageScaleUtil.jclass, "jm_createImage_5", AnimationFactoryImageScaleUtil.jvm_createImage_5)

AnimationFactoryImageScaleUtil.jvm_processAdjust_1 <- function(this, baseImageAnimationFactory) {
        scaleProperties <- JR.send(baseImageAnimationFactory, "jm_getScalePropertiesP_0")
        if (JR.get(scaleProperties, "scaleWidth") != 0 && JR.get(scaleProperties, "scaleHeight") != 0) {
            animationFactoryInitializationVisitor <- JR.send(baseImageAnimationFactory, "jm_getAnimationFactoryInitializationVisitorP_0")
            scaleX <- (JR.get(scaleProperties, "scaleWidth")) / (JR.get(animationFactoryInitializationVisitor, "width"))
            scaleY <- (JR.get(scaleProperties, "scaleHeight")) / (JR.get(animationFactoryInitializationVisitor, "height"))
            if ((scaleX == 1.0 && scaleY == 1.0) || (scaleX == 0.0 || scaleY == 0.0)) {
                invisible(NULL)
            } else {
                JR.set(animationFactoryInitializationVisitor, "dx", JR.d2i((JR.get(animationFactoryInitializationVisitor, "originalDx") * scaleX)))
                JR.set(animationFactoryInitializationVisitor, "dy", JR.d2i((JR.get(animationFactoryInitializationVisitor, "originalDy") * scaleY)))
            }
        } else {
            invisible(NULL)
        }
}
JR.defineMethod(AnimationFactoryImageScaleUtil.jclass, "jm_processAdjust_1", AnimationFactoryImageScaleUtil.jvm_processAdjust_1)



