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
# package org.allbinary.animation.text

CustomTextAnimation.jclass <- JR.newClass("CustomTextAnimation", function() TextAnimation.jclass, function() list(TextInterface.jclass),
    list(fontDebugFactory = NULL, fontSize = 0, font = NULL, lastText = NULL, hasChanged = FALSE, textWidth = 0), FALSE)
CustomTextAnimation.jclinitDone <- FALSE
CustomTextAnimation.jclinit <- function() {
    if (!CustomTextAnimation.jclinitDone) {
        CustomTextAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomTextAnimation.jfields <- function(this) {
    this$fontDebugFactory <- FontDebugFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$lastText <- JR.get(StringUtil.jm_getInstance_0(), "INIT_STRING")
    this$hasChanged <- TRUE
    invisible(NULL)
    invisible(NULL)
}

CustomTextAnimation.jinit_3 <- function(this, text, fontSize, animationBehavior) {
        TextAnimation.jinit_2(this, text, animationBehavior)
        CustomTextAnimation.jfields(this)
        this$fontSize <- fontSize
        this$font <- Font.jm_getFont_3(Font.jstatic_FACE_SYSTEM(), Font.jstatic_STYLE_PLAIN(), fontSize)
    invisible(this)
}
CustomTextAnimation.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(CustomTextAnimation.jclass); CustomTextAnimation.jinit_3(this, jp1, jp2, jp3); this }

CustomTextAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        existingFont <- JR.send(graphics, "jm_getFont_0")
        JR.send(this$fontDebugFactory, "jm_setFont_2", this$font, graphics)
        JR.sendSuper(CustomTextAnimation.jclass, this, "jm_paintXYNoUpdate_3", graphics, x, y)
        JR.send(this$fontDebugFactory, "jm_setFont_2", existingFont, graphics)
}
JR.defineMethod(CustomTextAnimation.jclass, "jm_paintXY_3", CustomTextAnimation.jvm_paintXY_3)

CustomTextAnimation.jvm_setScale_2 <- function(this, scaleX, scaleY) {
        if (scaleX != scaleY) {
            JR.throw(RuntimeException.jnew_0())
        }
        this$hasChanged <- TRUE
        this$font <- Font.jm_getFont_3(Font.jstatic_FACE_SYSTEM(), Font.jstatic_STYLE_PLAIN(), JR.d2i((this$fontSize * scaleX)))
}
JR.defineMethod(CustomTextAnimation.jclass, "jm_setScale_2", CustomTextAnimation.jvm_setScale_2)

CustomTextAnimation.jvm_setTextWithOnMeasure_2 <- function(this, text, textChangeListener) {
        JR.sendSuper(CustomTextAnimation.jclass, this, "jm_setTextWithOnMeasure_2", text, textChangeListener)
}
JR.defineMethod(CustomTextAnimation.jclass, "jm_setTextWithOnMeasure_2", CustomTextAnimation.jvm_setTextWithOnMeasure_2)

CustomTextAnimation.jvm_setText_1 <- function(this, text) {
        if (!JR.same(this$lastText, text)) {
            this$hasChanged <- TRUE
            this$lastText <- text
            JR.sendSuper(CustomTextAnimation.jclass, this, "jm_setText_1", text)
        }
}
JR.defineMethod(CustomTextAnimation.jclass, "jm_setText_1", CustomTextAnimation.jvm_setText_1)

CustomTextAnimation.jvm_getText_0 <- function(this) {
        return(this$lastText)
}
JR.defineMethod(CustomTextAnimation.jclass, "jm_getText_0", CustomTextAnimation.jvm_getText_0)

CustomTextAnimation.jvm_getWidth_0 <- function(this) {
        if (this$hasChanged) {
            this$textWidth <- JR.send(this$font, "jm_stringWidth_1", JR.aget(this$textArrayP, 0))
            this$hasChanged <- FALSE
        }
        return(this$textWidth)
}
JR.defineMethod(CustomTextAnimation.jclass, "jm_getWidth_0", CustomTextAnimation.jvm_getWidth_0)

CustomTextAnimation.jvm_getFontHeight_0 <- function(this) {
        return(JR.send(this$font, "jm_getHeight_0"))
}
JR.defineMethod(CustomTextAnimation.jclass, "jm_getFontHeight_0", CustomTextAnimation.jvm_getFontHeight_0)



