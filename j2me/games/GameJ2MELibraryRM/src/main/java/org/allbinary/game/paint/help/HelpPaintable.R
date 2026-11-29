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
# package org.allbinary.game.paint.help

HelpPaintable.jclass <- JR.newClass("HelpPaintable", function() Paintable.jclass, function() list(UpdateMyFontInterface.jclass),
    list(displayInfo = NULL, updateMyFontProcessor = NULL, myFontProcessor = NULL, anchor = 0, title = NULL, inputInfo = NULL, basicColor = NULL, titleBeginWidth = 0, beginWidthArray = NULL, charHeight = 0), FALSE)
HelpPaintable.jclinitDone <- FALSE
HelpPaintable.jclinit <- function() {
    if (!HelpPaintable.jclinitDone) {
        HelpPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HelpPaintable.jfields <- function(this) {
    this$displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
    this$updateMyFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$myFontProcessor <- this$updateMyFontProcessor
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
    this$inputInfo <- JR.send(StringUtil.jm_getInstance_0(), "jm_getArrayInstance_0")
    invisible(NULL)
    invisible(NULL)
    this$beginWidthArray <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY")
    invisible(NULL)
    invisible(NULL)
}

HelpPaintable.jinit_3 <- function(this, title, backgroundBasicColor, basicColor) {
    Paintable.jinit_0(this)
    HelpPaintable.jfields(this)
        this$title <- title
        this$basicColor <- basicColor
    invisible(this)
}
HelpPaintable.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(HelpPaintable.jclass); HelpPaintable.jinit_3(this, jp1, jp2, jp3); this }

HelpPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$titleBeginWidth <- (JR.shr(JR.send(font, "jm_stringWidth_1", this$title), 1))
        this$charHeight <- JR.send(font, "jm_getHeight_0")
        size <- JR.alength(this$inputInfo)
        {
            index <- 0
            while (index < size) {
            JR.aset(this$beginWidthArray, index, (JR.shr(JR.send(font, "jm_stringWidth_1", JR.aget(this$inputInfo, index)), 1)))
                index <- JR.i32(index + 1)
            }
        }
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(HelpPaintable.jclass, "jm_updateMeasurement_1", HelpPaintable.jvm_updateMeasurement_1)

HelpPaintable.jvm_setInputInfoP_1 <- function(this, inputInfo) {
        this$inputInfo <- inputInfo
        this$beginWidthArray <- JR.newArray(0, JR.alength(this$inputInfo))
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(HelpPaintable.jclass, "jm_setInputInfoP_1", HelpPaintable.jvm_setInputInfoP_1)

HelpPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        halfWidth <- JR.send(this$displayInfo, "jm_getLastHalfWidth_0")
        JR.send(graphics, "jm_setColor_1", JR.send(this$basicColor, "jm_intValue_0"))
        JR.send(graphics, "jm_drawString_4", this$title, JR.i32(halfWidth - this$titleBeginWidth), this$charHeight, this$anchor)
        size <- JR.alength(this$inputInfo)
        {
            index <- 0
            while (index < size) {
            JR.send(graphics, "jm_drawString_4", JR.aget(this$inputInfo, index), JR.i32(halfWidth - JR.aget(this$beginWidthArray, index)), JR.imul((JR.i32(index + 3)), this$charHeight), this$anchor)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(HelpPaintable.jclass, "jm_paint_1", HelpPaintable.jvm_paint_1)



