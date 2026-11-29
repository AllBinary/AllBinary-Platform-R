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
# package org.allbinary.animation.text

CustomTextAnimationFactory.jclass <- JR.newClass("CustomTextAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(logUtil = NULL, animationBehaviorFactory = NULL, basicColor = NULL, text = NULL, initScaleHeight = 0, dx = 0, dy = 0, font = NULL, scaleProperties = NULL), FALSE)
CustomTextAnimationFactory.jclinitDone <- FALSE
CustomTextAnimationFactory.jclinit <- function() {
    if (!CustomTextAnimationFactory.jclinitDone) {
        CustomTextAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomTextAnimationFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK")
    invisible(NULL)
    invisible(NULL)
    this$dx <- 0
    this$dy <- 0
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CustomTextAnimationFactory.jinit_3 <- function(this, text, fontSize, animationBehaviorFactory) {
    JObject.jinit_0(this)
    CustomTextAnimationFactory.jfields(this)
        this$scaleProperties <- ScaleProperties.jnew_0()
        this$text <- text
        JR.set(this$scaleProperties, "scaleHeight", JR.i32(fontSize - (JR.idiv(fontSize, 4))))
        this$initScaleHeight <- JR.get(this$scaleProperties, "scaleHeight")
        this$animationBehaviorFactory <- animationBehaviorFactory
        this$font <- Font.jm_getFont_3(Font.jstatic_FACE_SYSTEM(), Font.jstatic_STYLE_PLAIN(), this$initScaleHeight)
    invisible(this)
}
CustomTextAnimationFactory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CustomTextAnimationFactory.jclass); CustomTextAnimationFactory.jinit_3(this, jp1, jp2, jp3); this }

CustomTextAnimationFactory.jm_createDXY_5 <- function(text, fontSize, dx, dy, animationBehaviorFactory) {
        customTextAnimationFactory <- CustomTextAnimationFactory.jnew_3(text, fontSize, animationBehaviorFactory)
        JR.set(customTextAnimationFactory, "dx", dx)
        JR.set(customTextAnimationFactory, "dy", dy)
        return(customTextAnimationFactory)
}

CustomTextAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        customTextAnimation <- NULL
        if (this$dx != 0 || this$dy != 0) {
            customTextAnimation <- AdjustCustomTextAnimation.jnew_5(this$text, JR.get(this$scaleProperties, "scaleHeight"), this$dx, this$dy, JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0"))
        } else {
            customTextAnimation <- CustomTextAnimation.jnew_3(this$text, JR.get(this$scaleProperties, "scaleHeight"), JR.send(this$animationBehaviorFactory, "jm_getOrCreateInstance_0"))
        }
        JR.send(customTextAnimation, "jm_setBasicColorP_1", this$basicColor)
        return(customTextAnimation)
}
JR.defineMethod(CustomTextAnimationFactory.jclass, "jm_getInstance_1", CustomTextAnimationFactory.jvm_getInstance_1)

CustomTextAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
}
JR.defineMethod(CustomTextAnimationFactory.jclass, "jm_setInitialScale_1", CustomTextAnimationFactory.jvm_setInitialScale_1)

CustomTextAnimationFactory.jvm_getWidth_0 <- function(this) {
        return(JR.send(this$font, "jm_stringWidth_1", this$text))
}
JR.defineMethod(CustomTextAnimationFactory.jclass, "jm_getWidth_0", CustomTextAnimationFactory.jvm_getWidth_0)

CustomTextAnimationFactory.jvm_getHeight_0 <- function(this) {
        return(JR.send(this$font, "jm_getHeight_0"))
}
JR.defineMethod(CustomTextAnimationFactory.jclass, "jm_getHeight_0", CustomTextAnimationFactory.jvm_getHeight_0)



