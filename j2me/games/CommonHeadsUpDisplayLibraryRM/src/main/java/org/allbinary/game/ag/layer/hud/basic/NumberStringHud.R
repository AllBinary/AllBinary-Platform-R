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
# package org.allbinary.game.ag.layer.hud.basic

NumberStringHud.jclass <- JR.newClass("NumberStringHud", function() BasicHud.jclass, function() list(PaintableInterface.jclass),
    list(primitiveLongUtil = NULL, prependString = NULL, PREPEND_STRING = NULL, value = 0, max = 0, offset = 0, valueString = NULL, valueTotalDigits = 0), FALSE)
NumberStringHud.jclinitDone <- FALSE
NumberStringHud.jclinit <- function() {
    if (!NumberStringHud.jclinitDone) {
        NumberStringHud.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NumberStringHud.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

NumberStringHud.jinit_6 <- function(this, prependString, max, location, direction, bufferZone, basicColor) {
        BasicHud.jinit_4(this, location, direction, bufferZone, basicColor)
        NumberStringHud.jfields(this)
        this$prependString <- prependString
        this$PREPEND_STRING <- JR.toCharArray(prependString)
        this$valueString <- JR.aget(JR.get(PrimitiveLongSingleton.jm_getInstance_0(), "NUMBER_CHAR_ARRAYS"), 0)
        this$primitiveLongUtil <- PrimitiveLongUtil.jm_createPowerOfTen_1(JR.i32(max + 1))
        this$max <- max
        this$value <- 0
        if (direction == 0) {
            JR.throw(RuntimeException.jnew_1(JR.get(BasicHudFactory.jm_getInstance_0(), "DIRECTION_EXCEPTION")))
        }
    invisible(this)
}
NumberStringHud.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(NumberStringHud.jclass); NumberStringHud.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

NumberStringHud.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$offset <- JR.i32(JR.send(font, "jm_stringWidth_1", this$prependString) + MyFontProcessor.jm_defaultCharWidth_1(font))
        JR.sendSuper(NumberStringHud.jclass, this, "jm_updateMeasurement_1", graphics)
}
JR.defineMethod(NumberStringHud.jclass, "jm_updateMeasurement_1", NumberStringHud.jvm_updateMeasurement_1)

NumberStringHud.jvm_get_0 <- function(this) {
        return(this$value)
}
JR.defineMethod(NumberStringHud.jclass, "jm_get_0", NumberStringHud.jvm_get_0)

NumberStringHud.jvm_add_1 <- function(this, value) {
        JR.send(this, "jm_set_1", JR.i32(this$value + value))
}
JR.defineMethod(NumberStringHud.jclass, "jm_add_1", NumberStringHud.jvm_add_1)

NumberStringHud.jvm_set_1 <- function(this, value) {
        this$value <- value
        if (this$value > this$max) {
            this$value <- 0
        }
        this$valueString <- JR.send(this$primitiveLongUtil, "jm_getCharArray_1", this$value)
        this$valueTotalDigits <- JR.send(this$primitiveLongUtil, "jm_getCurrentTotalDigits_0")
}
JR.defineMethod(NumberStringHud.jclass, "jm_set_1", NumberStringHud.jvm_set_1)

NumberStringHud.jvm_reduce_1 <- function(this, value) {
        JR.send(this, "jm_set_1", JR.i32(this$value - value))
}
JR.defineMethod(NumberStringHud.jclass, "jm_reduce_1", NumberStringHud.jvm_reduce_1)

NumberStringHud.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(NumberStringHud.jclass, this, "jm_paintDX_8", graphics, this$PREPEND_STRING, 0, JR.alength(this$PREPEND_STRING), this$valueString, 0, this$valueTotalDigits, this$offset)
}
JR.defineMethod(NumberStringHud.jclass, "jm_paint_1", NumberStringHud.jvm_paint_1)

NumberStringHud.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        charArray <- this$PREPEND_STRING
        len <- JR.alength(this$PREPEND_STRING)
        charArray2 <- this$valueString
        len2 <- this$valueTotalDigits
        JR.send(this$basicSetColorUtil, "jm_setBasicColorP_2", graphics, JR.send(this, "jm_getBasicColorP_0"))
        JR.send(graphics, "jm_drawChars_6", charArray, 0, len, x, y, 0)
        JR.send(graphics, "jm_drawChars_6", charArray2, 0, len2, JR.i32(x - this$offset), y, 0)
}
JR.defineMethod(NumberStringHud.jclass, "jm_paintXY_3", NumberStringHud.jvm_paintXY_3)

NumberStringHud.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(NumberStringHud.jclass, "jm_paintThreed_1", NumberStringHud.jvm_paintThreed_1)



