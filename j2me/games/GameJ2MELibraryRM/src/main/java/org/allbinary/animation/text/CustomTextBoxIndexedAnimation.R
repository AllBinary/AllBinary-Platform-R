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

CustomTextBoxIndexedAnimation.jclass <- JR.newClass("CustomTextBoxIndexedAnimation", function() IndexedAnimation.jclass, function() list(RawKeyEventListener.jclass, UpdateMyFontInterface.jclass, TextInterface.jclass),
    list(customTextBox = NULL, lastText = NULL, hasChanged = FALSE, textChangeListener = NULL), FALSE)
CustomTextBoxIndexedAnimation.jclinitDone <- FALSE
CustomTextBoxIndexedAnimation.jclinit <- function() {
    if (!CustomTextBoxIndexedAnimation.jclinitDone) {
        CustomTextBoxIndexedAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomTextBoxIndexedAnimation.jfields <- function(this) {
    invisible(NULL)
    this$lastText <- JR.get(StringUtil.jm_getInstance_0(), "INIT_STRING")
    this$hasChanged <- TRUE
    this$textChangeListener <- TextChangeListener.jm_getInstance_0()
    invisible(NULL)
}

CustomTextBoxIndexedAnimation.jinit_1 <- function(this, customTextBox) {
        IndexedAnimation.jinit_1(this, AnimationBehavior.jm_getInstance_0())
        CustomTextBoxIndexedAnimation.jfields(this)
        this$customTextBox <- customTextBox
    invisible(this)
}
CustomTextBoxIndexedAnimation.jnew_1 <- function(jp1) { this <- JR.newObject(CustomTextBoxIndexedAnimation.jclass); CustomTextBoxIndexedAnimation.jinit_1(this, jp1); this }

CustomTextBoxIndexedAnimation.jvm_setBasicColorP_1 <- function(this, basicColor) {
        JR.send(JR.send(this$customTextBox, "jm_getTextFieldItem_0"), "jm_setForegroundBasicColorP_1", basicColor)
}
JR.defineMethod(CustomTextBoxIndexedAnimation.jclass, "jm_setBasicColorP_1", CustomTextBoxIndexedAnimation.jvm_setBasicColorP_1)

CustomTextBoxIndexedAnimation.jvm_setBackgroundBasicColorP_1 <- function(this, basicColor) {
        JR.send(JR.send(this$customTextBox, "jm_getTextFieldItem_0"), "jm_setBackgroundBasicColorP_1", basicColor)
}
JR.defineMethod(CustomTextBoxIndexedAnimation.jclass, "jm_setBackgroundBasicColorP_1", CustomTextBoxIndexedAnimation.jvm_setBackgroundBasicColorP_1)

CustomTextBoxIndexedAnimation.jvm_setTextWithOnMeasure_2 <- function(this, text, textChangeListener) {
        JR.send(this, "jm_setText_1", text)
        this$textChangeListener <- textChangeListener
}
JR.defineMethod(CustomTextBoxIndexedAnimation.jclass, "jm_setTextWithOnMeasure_2", CustomTextBoxIndexedAnimation.jvm_setTextWithOnMeasure_2)

CustomTextBoxIndexedAnimation.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        JR.send(this$textChangeListener, "jm_onMeasure_0")
        this$textChangeListener <- TextChangeListener.jm_getInstance_0()
}
JR.defineMethod(CustomTextBoxIndexedAnimation.jclass, "jm_updateMeasurement_1", CustomTextBoxIndexedAnimation.jvm_updateMeasurement_1)

CustomTextBoxIndexedAnimation.jvm_setText_1 <- function(this, text) {
        if (!JR.same(this$lastText, text)) {
            this$hasChanged <- TRUE
            this$lastText <- text
            JR.send(JR.send(this$customTextBox, "jm_getTextFieldItem_0"), "jm_setString_1", text)
        }
}
JR.defineMethod(CustomTextBoxIndexedAnimation.jclass, "jm_setText_1", CustomTextBoxIndexedAnimation.jvm_setText_1)

CustomTextBoxIndexedAnimation.jvm_getText_0 <- function(this) {
        return(JR.send(JR.send(this$customTextBox, "jm_getTextFieldItem_0"), "jm_getString_0"))
}
JR.defineMethod(CustomTextBoxIndexedAnimation.jclass, "jm_getText_0", CustomTextBoxIndexedAnimation.jvm_getText_0)

CustomTextBoxIndexedAnimation.jvm_onEventRaw_3 <- function(this, keyCode, deviceId, repeated) {
        JR.send(this$customTextBox, "jm_onEventRaw_3", keyCode, deviceId, repeated)
}
JR.defineMethod(CustomTextBoxIndexedAnimation.jclass, "jm_onEventRaw_3", CustomTextBoxIndexedAnimation.jvm_onEventRaw_3)

CustomTextBoxIndexedAnimation.jvm_getFontHeight_0 <- function(this) {
        return(JR.send(JR.send(this$customTextBox, "jm_getTextFieldItem_0"), "jm_getFontHeight_0"))
}
JR.defineMethod(CustomTextBoxIndexedAnimation.jclass, "jm_getFontHeight_0", CustomTextBoxIndexedAnimation.jvm_getFontHeight_0)

CustomTextBoxIndexedAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$customTextBox, "jm_paintXY_3", graphics, x, y)
}
JR.defineMethod(CustomTextBoxIndexedAnimation.jclass, "jm_paintXY_3", CustomTextBoxIndexedAnimation.jvm_paintXY_3)

CustomTextBoxIndexedAnimation.jvm_paintThreedXYZ_4 <- function(this, graphics, x, y, z) {
}
JR.defineMethod(CustomTextBoxIndexedAnimation.jclass, "jm_paintThreedXYZ_4", CustomTextBoxIndexedAnimation.jvm_paintThreedXYZ_4)

CustomTextBoxIndexedAnimation.jvm_getWidth_0 <- function(this) {
        return(JR.sendSuper(CustomTextBoxIndexedAnimation.jclass, this, "jm_getWidth_0"))
}
JR.defineMethod(CustomTextBoxIndexedAnimation.jclass, "jm_getWidth_0", CustomTextBoxIndexedAnimation.jvm_getWidth_0)



