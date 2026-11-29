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
# package org.allbinary.game.paint

#AndroidToJ2ME
AboutPaintable.jclass <- JR.newClass("AboutPaintable", function() Paintable.jclass, function() list(UpdateMyFontInterface.jclass),
    list(displayInfoSingleton = NULL, ABOUT = NULL, info = NULL, developers = NULL, paintableArray = NULL, myFontProcessor = NULL, charHeight = 0, aboutBeginWidth = 0, infoBeginWidth = NULL, developersBeginWidth = NULL, anchor = 0), FALSE)
AboutPaintable.jclinitDone <- FALSE
AboutPaintable.jclinit <- function() {
    if (!AboutPaintable.jclinitDone) {
        AboutPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AboutPaintable.jfields <- function(this) {
    this$displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
    this$ABOUT <- JR.get(CanvasStrings.jm_getInstance_0(), "ABOUT")
    invisible(NULL)
    invisible(NULL)
    this$paintableArray <- JR.arrayOf(list(), this)
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
}

AboutPaintable.jinit_2 <- function(this, info, developers) {
    Paintable.jinit_0(this)
    AboutPaintable.jfields(this)
        this$info <- info
        this$infoBeginWidth <- JR.newArray(0, JR.alength(this$info))
        this$developers <- developers
        this$developersBeginWidth <- JR.newArray(0, JR.alength(this$developers))
    invisible(this)
}
AboutPaintable.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(AboutPaintable.jclass); AboutPaintable.jinit_2(this, jp1, jp2); this }

AboutPaintable.jm_getInstance_2 <- function(info, developers) {
        return(AboutPaintable.jnew_2(info, developers))
}

AboutPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$charHeight <- JR.send(font, "jm_getHeight_0")
        this$aboutBeginWidth <- (JR.shr(JR.send(font, "jm_stringWidth_1", this$ABOUT), 1))
        infoSize <- JR.alength(this$info)
        {
            index <- 0
            while (index < infoSize) {
            JR.aset(this$infoBeginWidth, index, (JR.shr(JR.send(font, "jm_stringWidth_1", JR.aget(this$info, index)), 1)))
                index <- JR.i32(index + 1)
            }
        }
        size <- JR.alength(this$developers)
        {
            index <- 0
            while (index < size) {
            JR.aset(this$developersBeginWidth, index, (JR.shr(JR.send(font, "jm_stringWidth_1", JR.aget(this$developers, index)), 1)))
                index <- JR.i32(index + 1)
            }
        }
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(AboutPaintable.jclass, "jm_updateMeasurement_1", AboutPaintable.jvm_updateMeasurement_1)

AboutPaintable.jvm_getPaintableArrayInstance_0 <- function(this) {
        return(this$paintableArray)
}
JR.defineMethod(AboutPaintable.jclass, "jm_getPaintableArrayInstance_0", AboutPaintable.jvm_getPaintableArrayInstance_0)

AboutPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        halfWidth <- JR.send(this$displayInfoSingleton, "jm_getLastHalfWidth_0")
        JR.send(graphics, "jm_drawString_4", this$ABOUT, JR.i32(halfWidth - this$aboutBeginWidth), JR.imul(2, this$charHeight), this$anchor)
        infoSize <- JR.alength(this$info)
        {
            index <- 0
            while (index < infoSize) {
            JR.send(graphics, "jm_drawString_4", JR.aget(this$info, index), JR.i32(halfWidth - JR.aget(this$infoBeginWidth, index)), JR.imul((JR.i32(4 + index)), this$charHeight), this$anchor)
                index <- JR.i32(index + 1)
            }
        }
        size <- JR.alength(this$developers)
        {
            index <- 0
            while (index < size) {
            JR.send(graphics, "jm_drawString_4", JR.aget(this$developers, index), JR.i32(halfWidth - JR.aget(this$developersBeginWidth, index)), JR.imul((JR.i32(JR.i32(5 + infoSize) + index)), this$charHeight), this$anchor)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(AboutPaintable.jclass, "jm_paint_1", AboutPaintable.jvm_paint_1)



