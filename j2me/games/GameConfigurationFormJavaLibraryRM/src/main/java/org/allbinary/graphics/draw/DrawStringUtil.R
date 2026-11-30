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

DrawStringUtil.jclass <- JR.newClass("DrawStringUtil", function() JObject.jclass, function() list(),
    list(EMPTY_STRING = NULL, anchor = 0), FALSE)
DrawStringUtil.jcell_instance <- NULL
DrawStringUtil.jclinitDone <- FALSE
DrawStringUtil.jclinit <- function() {
    if (!DrawStringUtil.jclinitDone) {
        DrawStringUtil.jclinitDone <<- TRUE
        DrawStringUtil.jcell_instance <<- DrawStringUtil.jnew_0()
    }
    invisible(NULL)
}
DrawStringUtil.jstatic_instance <- function() { DrawStringUtil.jclinit(); DrawStringUtil.jcell_instance }
DrawStringUtil.jsetstatic_instance <- function(jvalue) { DrawStringUtil.jclinit(); DrawStringUtil.jcell_instance <<- jvalue; invisible(jvalue) }

DrawStringUtil.jfields <- function(this) {
    this$EMPTY_STRING <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}
DrawStringUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DrawStringUtil.jfields(this)
    invisible(this)
}
DrawStringUtil.jnew_0 <- function() { this <- JR.newObject(DrawStringUtil.jclass); DrawStringUtil.jinit_0(this); this }

DrawStringUtil.jm_getInstance_0 <- function() {
        return(DrawStringUtil.jstatic_instance())
}

DrawStringUtil.jvm_drawCenterString_6 <- function(this, graphics, string, offset, length, x, y) {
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
JR.defineMethod(DrawStringUtil.jclass, "jm_drawCenterString_6", DrawStringUtil.jvm_drawCenterString_6)

DrawStringUtil.jvm_drawCenterStrings_6 <- function(this, graphics, stringArray, maxWidth, charHeight, x, y) {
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
                    JR.send(this, "jm_drawCenterString_6", graphics, string, offset, currentLength, x, JR.i32(y + (JR.imul((JR.i32(index + { jvalue <- extraLines; extraLines <- JR.i32(jvalue + 1); jvalue })), charHeight))))
                    offset <- JR.i32(offset + currentLength)
                    currentLength <- linePortion
                }
                extraLines <- JR.i32(extraLines - 1)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(DrawStringUtil.jclass, "jm_drawCenterStrings_6", DrawStringUtil.jvm_drawCenterStrings_6)



