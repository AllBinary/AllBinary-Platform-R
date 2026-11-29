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
# package org.allbinary.graphics.paint

SimpleTextPaintable.jclass <- JR.newClass("SimpleTextPaintable", function() Paintable.jclass, function() list(UpdateMyFontInterface.jclass),
    list(displayInfoSingleton = NULL, updateMyFontProcessor = NULL, myFontProcessor = NULL, text = NULL, basicColor = NULL, topScoresWidth = 0, fontHeight = 0, anchor = 0), FALSE)
SimpleTextPaintable.jclinitDone <- FALSE
SimpleTextPaintable.jclinit <- function() {
    if (!SimpleTextPaintable.jclinitDone) {
        SimpleTextPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SimpleTextPaintable.jfields <- function(this) {
    this$displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
    this$updateMyFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$myFontProcessor <- this$updateMyFontProcessor
    invisible(NULL)
    invisible(NULL)
    this$topScoresWidth <- 0
    this$fontHeight <- 0
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

SimpleTextPaintable.jinit_2 <- function(this, text, basicColor) {
    Paintable.jinit_0(this)
    SimpleTextPaintable.jfields(this)
        this$text <- text
        this$basicColor <- basicColor
    invisible(this)
}
SimpleTextPaintable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(SimpleTextPaintable.jclass); SimpleTextPaintable.jinit_2(this, jp1, jp2); this }

SimpleTextPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$topScoresWidth <- (JR.shr(JR.send(font, "jm_stringWidth_1", this$text), 1))
        this$fontHeight <- JR.send(font, "jm_getHeight_0")
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(SimpleTextPaintable.jclass, "jm_updateMeasurement_1", SimpleTextPaintable.jvm_updateMeasurement_1)

SimpleTextPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        width <- JR.aget(JR.send(this$displayInfoSingleton, "jm_getLast_0"), JR.get(this$displayInfoSingleton, "WIDTH"))
        JR.send(graphics, "jm_setColor_1", JR.send(JR.send(this, "jm_getBasicColorP_0"), "jm_intValue_0"))
        JR.send(graphics, "jm_drawString_4", this$text, JR.i32((JR.shr(width, 1)) - this$topScoresWidth), this$fontHeight, this$anchor)
}
JR.defineMethod(SimpleTextPaintable.jclass, "jm_paint_1", SimpleTextPaintable.jvm_paint_1)

SimpleTextPaintable.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
}
JR.defineMethod(SimpleTextPaintable.jclass, "jm_setBasicColorP_1", SimpleTextPaintable.jvm_setBasicColorP_1)

SimpleTextPaintable.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(SimpleTextPaintable.jclass, "jm_getBasicColorP_0", SimpleTextPaintable.jvm_getBasicColorP_0)

SimpleTextPaintable.jvm_setText_1 <- function(this, text) {
        this$text <- text
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(SimpleTextPaintable.jclass, "jm_setText_1", SimpleTextPaintable.jvm_setText_1)

SimpleTextPaintable.jvm_getText_0 <- function(this) {
        return(this$text)
}
JR.defineMethod(SimpleTextPaintable.jclass, "jm_getText_0", SimpleTextPaintable.jvm_getText_0)



