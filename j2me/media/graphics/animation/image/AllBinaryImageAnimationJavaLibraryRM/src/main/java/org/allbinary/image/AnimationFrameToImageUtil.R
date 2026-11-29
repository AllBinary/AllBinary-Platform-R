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
# package org.allbinary.image

AnimationFrameToImageUtil.jclass <- JR.newClass("AnimationFrameToImageUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
AnimationFrameToImageUtil.jcell_instance <- NULL
AnimationFrameToImageUtil.jclinitDone <- FALSE
AnimationFrameToImageUtil.jclinit <- function() {
    if (!AnimationFrameToImageUtil.jclinitDone) {
        AnimationFrameToImageUtil.jclinitDone <<- TRUE
        AnimationFrameToImageUtil.jcell_instance <<- AnimationFrameToImageUtil.jnew_0()
    }
    invisible(NULL)
}
AnimationFrameToImageUtil.jstatic_instance <- function() { AnimationFrameToImageUtil.jclinit(); AnimationFrameToImageUtil.jcell_instance }
AnimationFrameToImageUtil.jsetstatic_instance <- function(jvalue) { AnimationFrameToImageUtil.jclinit(); AnimationFrameToImageUtil.jcell_instance <<- jvalue; invisible(jvalue) }

AnimationFrameToImageUtil.jfields <- function(this) {
    invisible(NULL)
}
AnimationFrameToImageUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AnimationFrameToImageUtil.jfields(this)
    invisible(this)
}
AnimationFrameToImageUtil.jnew_0 <- function() { this <- JR.newObject(AnimationFrameToImageUtil.jclass); AnimationFrameToImageUtil.jinit_0(this); this }

AnimationFrameToImageUtil.jm_getInstance_0 <- function() {
        return(AnimationFrameToImageUtil.jstatic_instance())
}

AnimationFrameToImageUtil.jvm_getInstanceTranslate_3 <- function(this, width, height, animationInterface) {
        image <- JR.send(GameFeatureImageCacheFactory.jm_getInstance_0(), "jm_get_3", JR.className(AnimationFrameToImageUtil.jstatic_instance()), (JR.shr((JR.imul(width, 3)), 1)), (JR.shr((JR.imul(height, 3)), 1)))
        graphics <- JR.send(image, "jm_getGraphics_0")
        tranlateX <- (JR.shr(width, 2))
        tranlateY <- (JR.shr(height, 2))
        JR.send(graphics, "jm_translate_2", tranlateX, tranlateY)
        JR.send(animationInterface, "jm_paintXY_3", graphics, 0, 0)
        JR.send(graphics, "jm_translate_2", JR.i32(-tranlateX), JR.i32(-tranlateY))
        return(image)
}
JR.defineMethod(AnimationFrameToImageUtil.jclass, "jm_getInstanceTranslate_3", AnimationFrameToImageUtil.jvm_getInstanceTranslate_3)

AnimationFrameToImageUtil.jvm_getInstanceWH_3 <- function(this, width, height, animationInterface) {
        image <- JR.send(GameFeatureImageCacheFactory.jm_getInstance_0(), "jm_get_3", JR.className(AnimationFrameToImageUtil.jstatic_instance()), width, height)
        graphics <- JR.send(image, "jm_getGraphics_0")
        JR.send(animationInterface, "jm_paintXY_3", graphics, 0, 0)
        return(image)
}
JR.defineMethod(AnimationFrameToImageUtil.jclass, "jm_getInstanceWH_3", AnimationFrameToImageUtil.jvm_getInstanceWH_3)



