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
# package org.allbinary.graphics.draw

DrawVerticalStringUtil.jclass <- JR.newClass("DrawVerticalStringUtil", function() JObject.jclass, function() list(),
    list(EMPTY_STRING = NULL, anchor = 0, charHeight = 0, offsetY = 0, offsetXArray = NULL), FALSE)
DrawVerticalStringUtil.jcell_instance <- NULL
DrawVerticalStringUtil.jclinitDone <- FALSE
DrawVerticalStringUtil.jclinit <- function() {
    if (!DrawVerticalStringUtil.jclinitDone) {
        DrawVerticalStringUtil.jclinitDone <<- TRUE
        DrawVerticalStringUtil.jcell_instance <<- DrawVerticalStringUtil.jnew_0()
    }
    invisible(NULL)
}
DrawVerticalStringUtil.jstatic_instance <- function() { DrawVerticalStringUtil.jclinit(); DrawVerticalStringUtil.jcell_instance }
DrawVerticalStringUtil.jsetstatic_instance <- function(jvalue) { DrawVerticalStringUtil.jclinit(); DrawVerticalStringUtil.jcell_instance <<- jvalue; invisible(jvalue) }

DrawVerticalStringUtil.jfields <- function(this) {
    this$EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
    invisible(NULL)
    this$offsetXArray <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY")
    invisible(NULL)
}
DrawVerticalStringUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DrawVerticalStringUtil.jfields(this)
    invisible(this)
}
DrawVerticalStringUtil.jnew_0 <- function() { this <- JR.newObject(DrawVerticalStringUtil.jclass); DrawVerticalStringUtil.jinit_0(this); this }

DrawVerticalStringUtil.jm_getInstance_0 <- function() {
        return(DrawVerticalStringUtil.jstatic_instance())
}

DrawVerticalStringUtil.jvm_updateMeasurement_2 <- function(this, graphics, string) {
        openGLFeatureUtil <- OpenGLFeatureUtil.jm_getInstance_0()
        font <- JR.send(graphics, "jm_getFont_0")
        this$charHeight <- JR.send(font, "jm_getHeight_0")
        this$offsetY <- 0
        if (J2MEUtil.jm_isHTML_0()) {
            this$charHeight <- JR.i32(this$charHeight + (1))
        } else if (JR.send(openGLFeatureUtil, "jm_isAnyThreed_0")) {
            this$charHeight <- JR.i32(this$charHeight + (2))
            if (AndroidUtil.jm_isAndroid_0()) {
                invisible(NULL)
            } else {
                this$offsetY <- JR.i32(2 + (JR.idiv(JR.imul(this$charHeight, 2), 3)))
            }
        }
        size <- JR.length(string)
        aChar <- 0
        offsetXArray <- JR.newArray(0, size)
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            aChar <- JR.charAt(string, index)
            if (JR.send(openGLFeatureUtil, "jm_isAnyThreed_0")) {
                JR.aset(offsetXArray, index, JR.idiv(JR.send(font, "jm_charWidth_1", aChar), 2))
            }
                index <- JR.i32(index - 1)
            }
        }
        this$offsetXArray <- offsetXArray
}
JR.defineMethod(DrawVerticalStringUtil.jclass, "jm_updateMeasurement_2", DrawVerticalStringUtil.jvm_updateMeasurement_2)

DrawVerticalStringUtil.jvm_paintVerticle_5 <- function(this, graphics, string, x, y, anchor) {
        size <- JR.length(string)
        aChar <- 0
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            aChar <- JR.charAt(string, index)
            JR.send(graphics, "jm_drawChar_4", aChar, JR.i32(x + JR.aget(this$offsetXArray, index)), JR.i32(JR.i32(y + (JR.imul(this$charHeight, index))) + this$offsetY), anchor)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(DrawVerticalStringUtil.jclass, "jm_paintVerticle_5", DrawVerticalStringUtil.jvm_paintVerticle_5)

DrawVerticalStringUtil.jvm_drawCenterString_6 <- function(this, graphics, string, offset, length, x, y) {
        width <- (JR.shr(JR.send(JR.send(graphics, "jm_getFont_0"), "jm_substringWidth_3", string, offset, length), 1))
        jcaught1 <- tryCatch({
            JR.send(graphics, "jm_drawSubstring_6", string, offset, length, JR.i32(x - width), y, this$anchor)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "Exception: stringLength: "), "jm_appendint_1", JR.length(string)), "jm_append_1", " offset: "), "jm_appendint_1", offset), "jm_append_1", " currentLength: "), "jm_appendint_1", length)), this, "drawCenterString")
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DrawVerticalStringUtil.jclass, "jm_drawCenterString_6", DrawVerticalStringUtil.jvm_drawCenterString_6)

DrawVerticalStringUtil.jvm_drawCenterStrings_5 <- function(this, graphics, stringArray, maxWidth, x, y) {
        extraLines <- 0
        {
            index <- 0
            while (index < JR.alength(stringArray)) {
            string <- JR.aget(stringArray, index)
            if (!JR.same(string, this$EMPTY_STRING)) {
                width <- JR.send(JR.send(graphics, "jm_getFont_0"), "jm_stringWidth_1", string)
                minTotalLines <- 1
                if (width > maxWidth) {
                    minTotalLines <- JR.i32((JR.idiv(width, maxWidth)) + 1)
                }
                linePortion <- JR.idiv(JR.length(string), minTotalLines)
                offset <- 0
                currentLength <- linePortion
                size <- JR.length(string)
                while (offset < size) {
                    if (JR.i32(offset + currentLength) > size) {
                        currentLength <- JR.i32(size - offset)
                    }
                    if (JR.i32(offset + currentLength) != size) {
                        while (currentLength > 0 && !JR.same(JR.send(JR.aget(stringArray, index), "jm_charAt_1", JR.i32(offset + currentLength)), 32)) {
                            currentLength <- JR.i32(currentLength - 1)
                        }
                        if (currentLength <= 4) {
                            currentLength <- linePortion
                        }
                    }
                    JR.send(this, "jm_drawCenterString_6", graphics, string, offset, currentLength, x, JR.i32(y + (JR.imul((JR.i32(index + { jvalue <- extraLines; extraLines <- JR.i32(jvalue + 1); jvalue })), this$charHeight))))
                    offset <- JR.i32(offset + currentLength)
                    currentLength <- linePortion
                }
                extraLines <- JR.i32(extraLines - 1)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(DrawVerticalStringUtil.jclass, "jm_drawCenterStrings_5", DrawVerticalStringUtil.jvm_drawCenterStrings_5)



