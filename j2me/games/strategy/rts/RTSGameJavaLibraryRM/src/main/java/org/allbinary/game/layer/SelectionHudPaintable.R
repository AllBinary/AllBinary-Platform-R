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

SelectionHudPaintable.jclass <- JR.newClass("SelectionHudPaintable", function() InitUpdatePaintable.jclass, function() list(UpdateMyFontInterface.jclass),
    list(y = 0, primitiveLongUtil = NULL, updateMyFontProcessor = NULL, myFontProcessor = NULL, x = 0, textX = 0, imageX = 0, basicColor = NULL, color = 0, width = 0, height = 0, name = NULL, animationInterface = NULL, backgroundColor = 0), FALSE)
SelectionHudPaintable.jclinitDone <- FALSE
SelectionHudPaintable.jclinit <- function() {
    if (!SelectionHudPaintable.jclinitDone) {
        SelectionHudPaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SelectionHudPaintable.jfields <- function(this) {
    this$y <- JR.i32(JR.get(CommonButtons.jm_getInstance_0(), "STANDARD_BUTTON_SIZE") + 17)
    invisible(NULL)
    this$updateMyFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$myFontProcessor <- this$updateMyFontProcessor
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK")
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$name <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$animationInterface <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
    this$backgroundColor <- JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "GREY"), "jm_intValue_0")
    invisible(NULL)
}

SelectionHudPaintable.jinit_0 <- function(this) {
    InitUpdatePaintable.jinit_0(this)
    SelectionHudPaintable.jfields(this)
        JR.send(this, "jm_update_0")
        this$primitiveLongUtil <- PrimitiveLongUtil.jm_createPowerOfTen_1(10000)
    invisible(this)
}
SelectionHudPaintable.jnew_0 <- function() { this <- JR.newObject(SelectionHudPaintable.jclass); SelectionHudPaintable.jinit_0(this); this }

SelectionHudPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        commonButtons <- CommonButtons.jm_getInstance_0()
        font <- JR.send(graphics, "jm_getFont_0")
        JR.send(this, "jm_setHeight_1", JR.i32(JR.get(commonButtons, "STANDARD_BUTTON_SIZE") + JR.send(font, "jm_getHeight_0")))
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_updateMeasurement_1", SelectionHudPaintable.jvm_updateMeasurement_1)

SelectionHudPaintable.jvm_update_0 <- function(this) {
        commonButtons <- CommonButtons.jm_getInstance_0()
        touchButtonLocationHelper <- TouchButtonLocationHelper.jnew_0()
        displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
        this$x <- JR.i32(JR.get(commonButtons, "STANDARD_BUTTON_SIZE") + JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0"))
        this$textX <- JR.i32(JR.send(this, "jm_getX_0") + 4)
        this$width <- JR.i32(JR.send(displayInfoSingleton, "jm_getLastWidth_0") - JR.imul(JR.send(this, "jm_getX_0"), 2))
        this$imageX <- JR.i32(JR.i32(JR.send(this, "jm_getWidth_0") + JR.send(touchButtonLocationHelper, "jm_getColumnsRemainderHalf_0")) - 10)
        this$myFontProcessor <- this$updateMyFontProcessor
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_update_0", SelectionHudPaintable.jvm_update_0)

SelectionHudPaintable.jvm_updateSelectionInfo_0 <- function(this) {
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_updateSelectionInfo_0", SelectionHudPaintable.jvm_updateSelectionInfo_0)

SelectionHudPaintable.jvm_updateInfo_0 <- function(this) {
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_updateInfo_0", SelectionHudPaintable.jvm_updateInfo_0)

SelectionHudPaintable.jvm_getPrimitiveLongUtil_0 <- function(this) {
        return(this$primitiveLongUtil)
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_getPrimitiveLongUtil_0", SelectionHudPaintable.jvm_getPrimitiveLongUtil_0)

SelectionHudPaintable.jvm_setAnimationInterface_1 <- function(this, animationInterface) {
        this$animationInterface <- animationInterface
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_setAnimationInterface_1", SelectionHudPaintable.jvm_setAnimationInterface_1)

SelectionHudPaintable.jvm_getAnimationInterface_0 <- function(this) {
        return(this$animationInterface)
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_getAnimationInterface_0", SelectionHudPaintable.jvm_getAnimationInterface_0)

SelectionHudPaintable.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_setName_1", SelectionHudPaintable.jvm_setName_1)

SelectionHudPaintable.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_getName_0", SelectionHudPaintable.jvm_getName_0)

SelectionHudPaintable.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
        JR.send(this, "jm_setColor_1", JR.send(basicColor, "jm_intValue_0"))
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_setBasicColorP_1", SelectionHudPaintable.jvm_setBasicColorP_1)

SelectionHudPaintable.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_getBasicColorP_0", SelectionHudPaintable.jvm_getBasicColorP_0)

SelectionHudPaintable.jvm_setColor_1 <- function(this, color) {
        this$color <- color
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_setColor_1", SelectionHudPaintable.jvm_setColor_1)

SelectionHudPaintable.jvm_getColor_0 <- function(this) {
        return(this$color)
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_getColor_0", SelectionHudPaintable.jvm_getColor_0)

SelectionHudPaintable.jvm_getWidth_0 <- function(this) {
        return(this$width)
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_getWidth_0", SelectionHudPaintable.jvm_getWidth_0)

SelectionHudPaintable.jvm_setHeight_1 <- function(this, height) {
        this$height <- height
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_setHeight_1", SelectionHudPaintable.jvm_setHeight_1)

SelectionHudPaintable.jvm_getHeight_0 <- function(this) {
        return(this$height)
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_getHeight_0", SelectionHudPaintable.jvm_getHeight_0)

SelectionHudPaintable.jvm_getX_0 <- function(this) {
        return(this$x)
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_getX_0", SelectionHudPaintable.jvm_getX_0)

SelectionHudPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(graphics, "jm_setColor_1", this$backgroundColor)
        JR.send(graphics, "jm_drawRect_4", JR.send(this, "jm_getX_0"), this$y, JR.send(this, "jm_getWidth_0"), JR.send(this, "jm_getHeight_0"))
        JR.send(graphics, "jm_setColor_1", JR.send(this, "jm_getColor_0"))
        JR.send(graphics, "jm_drawString_4", JR.send(this, "jm_getName_0"), this$textX, this$y, 0)
}
JR.defineMethod(SelectionHudPaintable.jclass, "jm_paint_1", SelectionHudPaintable.jvm_paint_1)



