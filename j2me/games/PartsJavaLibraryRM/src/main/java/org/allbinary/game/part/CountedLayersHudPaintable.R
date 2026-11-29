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
# package org.allbinary.game.part

CountedLayersHudPaintable.jclass <- JR.newClass("CountedLayersHudPaintable", function() JObject.jclass, function() list(PaintableInterface.jclass, UpdateMyFontInterface.jclass),
    list(displayInfoSingleton = NULL, partInterfaceArray = NULL, countedTotalStringColor = 0, countedPartsBorder = 0, startIndex = 0, dropSize = 0, myFontProcessor = NULL, height = 0), FALSE)
CountedLayersHudPaintable.jcell_XXStringWidth <- 0
CountedLayersHudPaintable.jclinitDone <- FALSE
CountedLayersHudPaintable.jclinit <- function() {
    if (!CountedLayersHudPaintable.jclinitDone) {
        CountedLayersHudPaintable.jclinitDone <<- TRUE
        CountedLayersHudPaintable.jcell_XXStringWidth <<- 0
    }
    invisible(NULL)
}
CountedLayersHudPaintable.jstatic_XXStringWidth <- function() { CountedLayersHudPaintable.jclinit(); CountedLayersHudPaintable.jcell_XXStringWidth }
CountedLayersHudPaintable.jsetstatic_XXStringWidth <- function(jvalue) { CountedLayersHudPaintable.jclinit(); CountedLayersHudPaintable.jcell_XXStringWidth <<- jvalue; invisible(jvalue) }

CountedLayersHudPaintable.jfields <- function(this) {
    this$displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    invisible(NULL)
    invisible(NULL)
}

CountedLayersHudPaintable.jinit_5 <- function(this, partInterfaceArray, dropSize, startIndex, countedTotalStringColor, countedPartsBorder) {
    JObject.jinit_0(this)
    CountedLayersHudPaintable.jfields(this)
        this$partInterfaceArray <- partInterfaceArray
        this$startIndex <- startIndex
        this$countedTotalStringColor <- countedTotalStringColor
        this$countedPartsBorder <- countedPartsBorder
        this$dropSize <- dropSize
    invisible(this)
}
CountedLayersHudPaintable.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(CountedLayersHudPaintable.jclass); CountedLayersHudPaintable.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

CountedLayersHudPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$height <- JR.send(font, "jm_getHeight_0")
        if (this$dropSize > JR.send(font, "jm_getHeight_0")) {
            this$height <- this$dropSize
        }
        if (CountedLayersHudPaintable.jstatic_XXStringWidth() == 0) {
            XXString <- "XX"
            CountedLayersHudPaintable.jsetstatic_XXStringWidth(JR.send(font, "jm_stringWidth_1", XXString))
        }
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(CountedLayersHudPaintable.jclass, "jm_updateMeasurement_1", CountedLayersHudPaintable.jvm_updateMeasurement_1)

CountedLayersHudPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        lastWidth <- JR.send(this$displayInfoSingleton, "jm_getLastWidth_0")
        widthEdge <- JR.i32(lastWidth - this$dropSize)
        size <- JR.alength(this$partInterfaceArray)
        count <- 0
        y <- 0
        countedLayerInterfaceFactory <- NULL
        pickedUpLayerInterfaceFactoryInterface <- NULL
        layerInterface <- NULL
        charArray <- NULL
        {
            index <- this$startIndex
            while (index < size) {
            countedLayerInterfaceFactory <- JR.aget(this$partInterfaceArray, index)
            if (JR.send(countedLayerInterfaceFactory, "jm_getTotal_0") > 0) {
                pickedUpLayerInterfaceFactoryInterface <- JR.send(countedLayerInterfaceFactory, "jm_getCountedPickedUpLayerInterfaceFactory_0")
                layerInterface <- JR.send(pickedUpLayerInterfaceFactoryInterface, "jm_getIconLayer_0")
                y <- JR.i32(40 + (JR.imul(count, this$height)))
                JR.send(layerInterface, "jm_setPosition_3", widthEdge, y, JR.send(layerInterface, "jm_getZP_0"))
                JR.send(layerInterface, "jm_paint_1", graphics)
                JR.send(graphics, "jm_setColor_1", this$countedTotalStringColor)
                JR.send(countedLayerInterfaceFactory, "jm_paint_1", graphics)
                charArray <- JR.send(countedLayerInterfaceFactory, "jm_getTotalString_0")
                JR.send(graphics, "jm_drawChars_6", charArray, 0, JR.alength(charArray), JR.i32(widthEdge - JR.send(countedLayerInterfaceFactory, "jm_getXOffset_0")), y, 0)
                count <- JR.i32(count + 1)
            }
                index <- JR.i32(index + 1)
            }
        }
        if (count > 0) {
            JR.send(graphics, "jm_setColor_1", this$countedPartsBorder)
            JR.send(graphics, "jm_drawRect_4", JR.i32(lastWidth - (JR.i32(CountedLayersHudPaintable.jstatic_XXStringWidth() + this$dropSize))), 40, JR.i32(CountedLayersHudPaintable.jstatic_XXStringWidth() + this$dropSize), JR.i32((JR.imul(count, this$height)) + 3))
        }
}
JR.defineMethod(CountedLayersHudPaintable.jclass, "jm_paint_1", CountedLayersHudPaintable.jvm_paint_1)

CountedLayersHudPaintable.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(CountedLayersHudPaintable.jclass, "jm_paintThreed_1", CountedLayersHudPaintable.jvm_paintThreed_1)



