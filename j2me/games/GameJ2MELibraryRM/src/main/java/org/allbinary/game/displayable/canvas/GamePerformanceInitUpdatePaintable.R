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
# package org.allbinary.game.displayable.canvas

GamePerformanceInitUpdatePaintable.jclass <- JR.newClass("GamePerformanceInitUpdatePaintable", function() InitUpdatePaintable.jclass, function() list(UpdateMyFontInterface.jclass),
    list(halfHeight = 0, yArray = NULL, myFontProcessor = NULL, baseRefreshHelperCharArray = NULL, defaultStringWidth = 0, RED = 0), FALSE)
GamePerformanceInitUpdatePaintable.jclinitDone <- FALSE
GamePerformanceInitUpdatePaintable.jclinit <- function() {
    if (!GamePerformanceInitUpdatePaintable.jclinitDone) {
        GamePerformanceInitUpdatePaintable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GamePerformanceInitUpdatePaintable.jfields <- function(this) {
    this$halfHeight <- JR.send(DisplayInfoSingleton.jm_getInstance_0(), "jm_getLastHalfHeight_0")
    this$yArray <- JR.arrayOf(numeric(0), JR.i32(this$halfHeight + 30), JR.i32(this$halfHeight + 30), JR.i32(JR.i32(this$halfHeight + 30) + 15), JR.i32(JR.i32(this$halfHeight + 30) + 15), JR.i32(JR.i32(this$halfHeight + 30) + 30), JR.i32(JR.i32(this$halfHeight + 30) + 30), JR.i32(JR.i32(this$halfHeight + 30) + 45), JR.i32(JR.i32(this$halfHeight + 30) + 45))
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$baseRefreshHelperCharArray <- JR.newArray(0, 0, 0)
    invisible(NULL)
    this$RED <- JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "RED"), "jm_intValue_0")
    invisible(NULL)
}
GamePerformanceInitUpdatePaintable.jinit_0 <- function(this) {
    InitUpdatePaintable.jinit_0(this)
    GamePerformanceInitUpdatePaintable.jfields(this)
    invisible(this)
}
GamePerformanceInitUpdatePaintable.jnew_0 <- function() { this <- JR.newObject(GamePerformanceInitUpdatePaintable.jclass); GamePerformanceInitUpdatePaintable.jinit_0(this); this }

GamePerformanceInitUpdatePaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$defaultStringWidth <- MyFontProcessor.jm_defaultStringWidth_2(font, 2)
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(GamePerformanceInitUpdatePaintable.jclass, "jm_updateMeasurement_1", GamePerformanceInitUpdatePaintable.jvm_updateMeasurement_1)

GamePerformanceInitUpdatePaintable.jvm_init_0 <- function(this) {
}
JR.defineMethod(GamePerformanceInitUpdatePaintable.jclass, "jm_init_0", GamePerformanceInitUpdatePaintable.jvm_init_0)

GamePerformanceInitUpdatePaintable.jvm_update_0 <- function(this) {
        this$baseRefreshHelperCharArray <- JR.send(GameStatisticsFactory.jm_getInstance_0(), "jm_to2DCharArray_0")
}
JR.defineMethod(GamePerformanceInitUpdatePaintable.jclass, "jm_update_0", GamePerformanceInitUpdatePaintable.jvm_update_0)

GamePerformanceInitUpdatePaintable.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(graphics, "jm_setColor_1", this$RED)
        charArray <- NULL
        charArray2 <- NULL
        size2 <- 0
        size3 <- 0
        size <- JR.i32(JR.alength(this$baseRefreshHelperCharArray) - 2)
        {
            index <- size
            while (index >= 0) {
            charArray <- JR.aget(this$baseRefreshHelperCharArray, index)
            charArray2 <- JR.aget(this$baseRefreshHelperCharArray, JR.i32(index + 1))
            size2 <- JR.alength(charArray)
            size3 <- JR.alength(charArray2)
            JR.send(graphics, "jm_drawChars_6", charArray, 0, size2, 0, JR.aget(this$yArray, index), 0)
            JR.send(graphics, "jm_drawChars_6", charArray2, 0, size3, JR.imul(size2, this$defaultStringWidth), JR.aget(this$yArray, JR.i32(index + 1)), 0)
                index <- JR.i32(index - (2))
            }
        }
}
JR.defineMethod(GamePerformanceInitUpdatePaintable.jclass, "jm_paint_1", GamePerformanceInitUpdatePaintable.jvm_paint_1)



