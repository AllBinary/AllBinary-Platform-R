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

CustomTextBoxIndexedAnimationFactory.jclass <- JR.newClass("CustomTextBoxIndexedAnimationFactory", function() JObject.jclass, function() list(AnimationInterfaceFactoryInterface.jclass),
    list(logUtil = NULL, scaleProperties = NULL, maxLength = 0), FALSE)
CustomTextBoxIndexedAnimationFactory.jclinitDone <- FALSE
CustomTextBoxIndexedAnimationFactory.jclinit <- function() {
    if (!CustomTextBoxIndexedAnimationFactory.jclinitDone) {
        CustomTextBoxIndexedAnimationFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomTextBoxIndexedAnimationFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CustomTextBoxIndexedAnimationFactory.jinit_2 <- function(this, fontSize, maxLength) {
    JObject.jinit_0(this)
    CustomTextBoxIndexedAnimationFactory.jfields(this)
        this$scaleProperties <- ScaleProperties.jnew_0()
        JR.set(this$scaleProperties, "scaleHeight", fontSize)
        this$maxLength <- maxLength
    invisible(this)
}
CustomTextBoxIndexedAnimationFactory.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(CustomTextBoxIndexedAnimationFactory.jclass); CustomTextBoxIndexedAnimationFactory.jinit_2(this, jp1, jp2); this }

CustomTextBoxIndexedAnimationFactory.jvm_getInstance_1 <- function(this, instanceId) {
        abToGBUtil <- ABToGBUtil.jm_getInstance_0()
        abCanvas <- JR.get(abToGBUtil, "abCanvas")
        font <- Font.jm_getFont_3(Font.jstatic_FACE_SYSTEM(), Font.jstatic_STYLE_PLAIN(), JR.get(this$scaleProperties, "scaleHeight"))
        customTextBox <- CustomTextBox2.jnew_8(JR.send(abCanvas, "jm_getCustomCommandListener_0"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), this$maxLength, TextField.jstatic_ANY(), font, JR.send(JR.send(abCanvas, "jm_getLayerManager_0"), "jm_getBackgroundBasicColor_0"), JR.send(JR.send(abCanvas, "jm_getLayerManager_0"), "jm_getForegroundBasicColor_0"))
        return(CustomTextBoxIndexedAnimation.jnew_1(customTextBox))
}
JR.defineMethod(CustomTextBoxIndexedAnimationFactory.jclass, "jm_getInstance_1", CustomTextBoxIndexedAnimationFactory.jvm_getInstance_1)

CustomTextBoxIndexedAnimationFactory.jvm_setInitialScale_1 <- function(this, scaleProperties) {
        fontSize <- JR.get(this$scaleProperties, "scaleHeight")
        this$scaleProperties <- scaleProperties
        if (JR.get(this$scaleProperties, "scaleHeight") < 6) {
            JR.set(this$scaleProperties, "scaleHeight", fontSize)
        }
}
JR.defineMethod(CustomTextBoxIndexedAnimationFactory.jclass, "jm_setInitialScale_1", CustomTextBoxIndexedAnimationFactory.jvm_setInitialScale_1)



