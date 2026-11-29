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
OwnershipPaintable.jclass <- JR.newClass("OwnershipPaintable", function() Paintable.jclass, function() list(UpdateMyFontInterface.jclass),
    list(logUtil = NULL, displayInfo = NULL, myFontProcessor = NULL, COPYRIGHT = NULL, basicColor = NULL, color = 0, anchor = 0, COPYRIGHT_Y = 0, beginWidth = 0), FALSE)
OwnershipPaintable.jclinitDone <- FALSE
OwnershipPaintable.jclinit <- function() {
    if (!OwnershipPaintable.jclinitDone) {
        OwnershipPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OwnershipPaintable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$displayInfo <- DisplayInfoSingleton.jm_getInstance_0()
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$COPYRIGHT <- "AllBinary Copyright (c) 2011"
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "WHITE")
    this$color <- JR.send(this$basicColor, "jm_intValue_0")
    this$anchor <- Anchor.jstatic_TOP_LEFT()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

OwnershipPaintable.jinit_0 <- function(this) {
    Paintable.jinit_0(this)
    OwnershipPaintable.jfields(this)
    invisible(this)
}
OwnershipPaintable.jnew_0 <- function() { this <- JR.newObject(OwnershipPaintable.jclass); OwnershipPaintable.jinit_0(this); this }

OwnershipPaintable.jm_getInstance_0 <- function() {
        return(OwnershipPaintable.jnew_0())
}

OwnershipPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$COPYRIGHT_Y <- JR.imul(2, JR.send(font, "jm_getHeight_0"))
        this$beginWidth <- (JR.shr(JR.send(font, "jm_stringWidth_1", this$COPYRIGHT), 1))
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(OwnershipPaintable.jclass, "jm_updateMeasurement_1", OwnershipPaintable.jvm_updateMeasurement_1)

OwnershipPaintable.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
        this$color <- JR.send(basicColor, "jm_intValue_0")
}
JR.defineMethod(OwnershipPaintable.jclass, "jm_setBasicColorP_1", OwnershipPaintable.jvm_setBasicColorP_1)

OwnershipPaintable.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(OwnershipPaintable.jclass, "jm_getBasicColorP_0", OwnershipPaintable.jvm_getBasicColorP_0)

OwnershipPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(graphics, "jm_setColor_1", this$color)
        halfWidth <- JR.send(this$displayInfo, "jm_getLastHalfWidth_0")
        height <- JR.send(this$displayInfo, "jm_getLastHeight_0")
        JR.send(graphics, "jm_drawString_4", this$COPYRIGHT, JR.i32(halfWidth - this$beginWidth), JR.i32(height - this$COPYRIGHT_Y), this$anchor)
}
JR.defineMethod(OwnershipPaintable.jclass, "jm_paint_1", OwnershipPaintable.jvm_paint_1)



