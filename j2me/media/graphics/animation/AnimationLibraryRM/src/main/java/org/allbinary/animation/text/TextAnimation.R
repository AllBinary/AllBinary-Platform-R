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

TextAnimation.jclass <- JR.newClass("TextAnimation", function() IndexedAnimation.jclass, function() list(UpdateMyFontInterface.jclass),
    list(updateMyFontProcessor = NULL, myFontProcessor = NULL, textArrayP = NULL, anchor = 0, fontHeight = 0, offsetY = 0, textChangeListener = NULL), FALSE)
TextAnimation.jclinitDone <- FALSE
TextAnimation.jclinit <- function() {
    if (!TextAnimation.jclinitDone) {
        TextAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TextAnimation.jfields <- function(this) {
    this$updateMyFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$myFontProcessor <- this$updateMyFontProcessor
    this$textArrayP <- JR.get(StringUtil.jm_getInstance_0(), "ONE_EMPTY_STRING_ARRAY")
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    this$fontHeight <- 0
    this$offsetY <- 0
    this$textChangeListener <- TextChangeListener.jm_getInstance_0()
    invisible(NULL)
}

TextAnimation.jinit_2 <- function(this, text, animationBehavior) {
        IndexedAnimation.jinit_1(this, animationBehavior)
        TextAnimation.jfields(this)
        JR.send(this, "jm_setText_1", text)
    invisible(this)
}
TextAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(TextAnimation.jclass); TextAnimation.jinit_2(this, jp1, jp2); this }

TextAnimation.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$fontHeight <- JR.send(font, "jm_getHeight_0")
        adjustedFontHeight <- JR.d2i(-(this$fontHeight * 2.00))
        this$offsetY <- (if (JR.send(SWTJOGLProcessor.jm_getInstance_0(), "jm_isJOGL_0")) adjustedFontHeight else 0)
        JR.send(this$textChangeListener, "jm_onMeasure_0")
        this$textChangeListener <- TextChangeListener.jm_getInstance_0()
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(TextAnimation.jclass, "jm_updateMeasurement_1", TextAnimation.jvm_updateMeasurement_1)

TextAnimation.jvm_nextFrame_0 <- function(this) {
}
JR.defineMethod(TextAnimation.jclass, "jm_nextFrame_0", TextAnimation.jvm_nextFrame_0)

TextAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(this, "jm_paintXYNoUpdate_3", graphics, x, y)
}
JR.defineMethod(TextAnimation.jclass, "jm_paintXY_3", TextAnimation.jvm_paintXY_3)

TextAnimation.jvm_paintXYNoUpdate_3 <- function(this, graphics, x, y) {
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP3_3", graphics, JR.send(this, "jm_getBasicColorP_0"), JR.send(this, "jm_getColor_0"))
        size <- JR.alength(this$textArrayP)
        {
            index <- 0
            while (index < size) {
            JR.send(graphics, "jm_drawString_4", JR.aget(this$textArrayP, index), x, JR.i32(JR.i32(y + this$offsetY) + (JR.imul(index, this$fontHeight))), this$anchor)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(TextAnimation.jclass, "jm_paintXYNoUpdate_3", TextAnimation.jvm_paintXYNoUpdate_3)

TextAnimation.jvm_setTextWithOnMeasure_2 <- function(this, text, textChangeListener) {
        JR.send(this, "jm_setText_1", text)
        this$textChangeListener <- textChangeListener
}
JR.defineMethod(TextAnimation.jclass, "jm_setTextWithOnMeasure_2", TextAnimation.jvm_setTextWithOnMeasure_2)

TextAnimation.jvm_setText_1 <- function(this, text) {
        list <- BasicArrayListD.jnew_0()
        if (JR.length(text) > 0) {
            index <- 0
            startIndex <- 0
            endIndex <- 0
            while (index >= 0) {
                startIndex <- index
                index <- JR.indexOf(text, 10, startIndex)
                endIndex <- index
                if (index < 0) {
                    endIndex <- JR.length(text)
                }
                JR.send(list, "jm_add_1", JR.substring(text, startIndex, endIndex))
                if (index < 0) {
                    break
                }
                index <- JR.i32(index + 1)
            }
        }
        if (JR.send(list, "jm_size_0") > 0) {
            textArray <- JR.newArray(NULL, JR.send(list, "jm_size_0"))
            size <- JR.send(list, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                JR.aset(textArray, index, JR.send(list, "jm_get_1", index))
                    index <- JR.i32(index + 1)
                }
            }
            this$textArrayP <- textArray
        } else {
            this$textArrayP <- JR.get(StringUtil.jm_getInstance_0(), "ONE_EMPTY_STRING_ARRAY")
        }
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(TextAnimation.jclass, "jm_setText_1", TextAnimation.jvm_setText_1)

TextAnimation.jvm_getTextArray_0 <- function(this) {
        return(this$textArrayP)
}
JR.defineMethod(TextAnimation.jclass, "jm_getTextArray_0", TextAnimation.jvm_getTextArray_0)

TextAnimation.jvm_getFontHeight_0 <- function(this) {
        return(this$fontHeight)
}
JR.defineMethod(TextAnimation.jclass, "jm_getFontHeight_0", TextAnimation.jvm_getFontHeight_0)



