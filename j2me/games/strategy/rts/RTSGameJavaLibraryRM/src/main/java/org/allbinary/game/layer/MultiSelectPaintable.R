# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.layer

MultiSelectPaintable.jclass <- JR.newClass("MultiSelectPaintable", function() SelectionHudPaintable.jclass, function() list(),
    list(rootNameList = NULL, totalCharArray = NULL, rootNamesString = NULL, TOTAL = NULL, backgroundColor = 0, totalWidth = 0, textLine2Y = 0), FALSE)
MultiSelectPaintable.jclinitDone <- FALSE
MultiSelectPaintable.jclinit <- function() {
    if (!MultiSelectPaintable.jclinitDone) {
        MultiSelectPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultiSelectPaintable.jfields <- function(this) {
    this$rootNameList <- BasicArrayListD.jnew_0()
    this$totalCharArray <- JR.get(NullUtil.jm_getInstance_0(), "NULL_CHAR_ARRAY")
    this$rootNamesString <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$TOTAL <- "Total Selected: "
    this$backgroundColor <- JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "GREY"), "jm_intValue_0")
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

MultiSelectPaintable.jinit_0 <- function(this) {
    SelectionHudPaintable.jinit_0(this)
    MultiSelectPaintable.jfields(this)
    invisible(this)
}
MultiSelectPaintable.jnew_0 <- function() { this <- JR.newObject(MultiSelectPaintable.jclass); MultiSelectPaintable.jinit_0(this); this }

MultiSelectPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        JR.sendSuper(MultiSelectPaintable.jclass, this, "jm_updateMeasurement_1", graphics)
        font <- JR.send(graphics, "jm_getFont_0")
        this$totalWidth <- JR.send(font, "jm_stringWidth_1", this$TOTAL)
        this$textLine2Y <- (JR.i32(this$y + JR.send(font, "jm_getHeight_0")))
}
JR.defineMethod(MultiSelectPaintable.jclass, "jm_updateMeasurement_1", MultiSelectPaintable.jvm_updateMeasurement_1)

MultiSelectPaintable.jvm_update_1 <- function(this, list) {
        JR.send(this, "jm_clear_0")
        size <- JR.send(list, "jm_size_0")
        this$totalCharArray <- JR.send(JR.send(this, "jm_getPrimitiveLongUtil_0"), "jm_getCharArray_1", size)
        {
            index <- JR.i32(JR.send(list, "jm_size_0") - 1)
            while (index >= 0) {
            rtsLayer <- JR.send(list, "jm_get_1", index)
            if (!JR.send(this$rootNameList, "jm_contains_1", JR.send(rtsLayer, "jm_getRootName_0"))) {
                JR.send(this$rootNameList, "jm_add_1", JR.send(rtsLayer, "jm_getRootName_0"))
            }
                index <- JR.i32(index - 1)
            }
        }
        COMMA_SEP <- JR.get(CommonSeps.jm_getInstance_0(), "COMMA_SEP")
        stringBuffer <- StringMaker.jnew_0()
        {
            index <- JR.i32(JR.send(this$rootNameList, "jm_size_0") - 1)
            while (index >= 0) {
            rootName <- JR.send(this$rootNameList, "jm_get_1", index)
            JR.send(stringBuffer, "jm_append_1", rootName)
            if (index != 0) {
                JR.send(stringBuffer, "jm_append_1", COMMA_SEP)
            }
                index <- JR.i32(index - 1)
            }
        }
        this$rootNamesString <- JR.toString(stringBuffer)
}
JR.defineMethod(MultiSelectPaintable.jclass, "jm_update_1", MultiSelectPaintable.jvm_update_1)

MultiSelectPaintable.jvm_clear_0 <- function(this) {
        JR.send(this$rootNameList, "jm_clear_0")
}
JR.defineMethod(MultiSelectPaintable.jclass, "jm_clear_0", MultiSelectPaintable.jvm_clear_0)

MultiSelectPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(graphics, "jm_setColor_1", this$backgroundColor)
        JR.send(graphics, "jm_drawRect_4", JR.send(this, "jm_getX_0"), this$y, JR.send(this, "jm_getWidth_0"), JR.send(this, "jm_getHeight_0"))
        JR.send(graphics, "jm_setColor_1", JR.send(this, "jm_getColor_0"))
        JR.send(graphics, "jm_drawString_4", this$TOTAL, this$textX, this$y, 0)
        JR.send(graphics, "jm_drawChars_6", this$totalCharArray, 0, JR.send(JR.send(this, "jm_getPrimitiveLongUtil_0"), "jm_getCurrentTotalDigits_0"), JR.i32(this$textX + this$totalWidth), this$y, 0)
        JR.send(graphics, "jm_drawString_4", this$rootNamesString, this$textX, this$textLine2Y, 0)
}
JR.defineMethod(MultiSelectPaintable.jclass, "jm_paint_1", MultiSelectPaintable.jvm_paint_1)



