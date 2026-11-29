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
# package org.allbinary.game.layer.hud.basic

VelocityWidget.jclass <- JR.newClass("VelocityWidget", function() BasicHud.jclass, function() list(),
    list(KILOMETERS_PER_HOUR_STR = NULL, totalChars = 0, velocity = 0, maxVelocity = 0, string = NULL, totalDigits = 0, powerOfTenVelocity = 0, primitiveLongUtil = NULL, offset = 0, offset2 = 0), FALSE)
VelocityWidget.jclinitDone <- FALSE
VelocityWidget.jclinit <- function() {
    if (!VelocityWidget.jclinitDone) {
        VelocityWidget.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

VelocityWidget.jfields <- function(this) {
    this$KILOMETERS_PER_HOUR_STR <- JR.arrayOf(numeric(0), 32, utf8ToInt("k"), utf8ToInt("m"), utf8ToInt("/"), utf8ToInt("h"))
    this$totalChars <- JR.alength(this$KILOMETERS_PER_HOUR_STR)
    invisible(NULL)
    invisible(NULL)
    this$string <- JR.get(PrimitiveLongSingleton.jm_getInstance_0(), "ZERO")
    this$totalDigits <- 1
    invisible(NULL)
    invisible(NULL)
    this$offset <- 0
    this$offset2 <- 0
    invisible(NULL)
}

VelocityWidget.jinit_4 <- function(this, powerOfTenVelocity, location, direction, basicColor) {
        BasicHud.jinit_4(this, location, direction, 2, basicColor)
        VelocityWidget.jfields(this)
        this$powerOfTenVelocity <- powerOfTenVelocity
        this$maxVelocity <- powerOfTenVelocity
        this$velocity <- 0
        this$primitiveLongUtil <- PrimitiveLongUtil.jm_createPowerOfTen_1(powerOfTenVelocity)
        this$updateMaxHeight <- 14
    invisible(this)
}
VelocityWidget.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(VelocityWidget.jclass); VelocityWidget.jinit_4(this, jp1, jp2, jp3, jp4); this }

VelocityWidget.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$updateMaxWidth <- JR.imul(JR.send(font, "jm_getSize_0"), (JR.i32(JR.i32(5 + JR.send(MathUtil.jm_getInstance_0(), "jm_getTotalDigits_1", this$powerOfTenVelocity)) + 1)))
        JR.sendSuper(VelocityWidget.jclass, this, "jm_updateMeasurement_1", graphics)
        this$offset <- JR.i32(MyFontProcessor.jm_defaultStringWidth_2(font, JR.send(this$primitiveLongUtil, "jm_getMaxDigits_0")) + MyFontProcessor.jm_defaultStringWidth_2(font, 2))
        this$offset2 <- JR.i32(JR.i32(this$offset - MyFontProcessor.jm_defaultStringWidth_2(font, this$totalDigits)) - MyFontProcessor.jm_defaultStringWidth_2(font, 2))
}
JR.defineMethod(VelocityWidget.jclass, "jm_updateMeasurement_1", VelocityWidget.jvm_updateMeasurement_1)

VelocityWidget.jvm_get_0 <- function(this) {
        return(this$velocity)
}
JR.defineMethod(VelocityWidget.jclass, "jm_get_0", VelocityWidget.jvm_get_0)

VelocityWidget.jvm_add_1 <- function(this, value) {
        JR.send(this, "jm_set_1", JR.i32(this$velocity + value))
}
JR.defineMethod(VelocityWidget.jclass, "jm_add_1", VelocityWidget.jvm_add_1)

VelocityWidget.jvm_set_1 <- function(this, value) {
        lastVelocity <- this$velocity
        this$velocity <- value
        if (this$velocity > this$maxVelocity) {
            this$velocity <- 0
        }
        if (lastVelocity != this$velocity) {
            this$string <- JR.send(this$primitiveLongUtil, "jm_getCharArray_1", JR.imul(this$velocity, 18))
            if (JR.send(OpenGLFeatureUtil.jm_getInstance_0(), "jm_isAnyThreed_0")) {
                this$totalDigits <- JR.i32(JR.send(this$primitiveLongUtil, "jm_getCurrentTotalDigits_0") + 1)
            } else {
                this$totalDigits <- JR.send(this$primitiveLongUtil, "jm_getCurrentTotalDigits_0")
            }
            this$myFontProcessor <- this$updateMyFontProcessor
        }
}
JR.defineMethod(VelocityWidget.jclass, "jm_set_1", VelocityWidget.jvm_set_1)

VelocityWidget.jvm_reduce_1 <- function(this, value) {
        JR.send(this, "jm_set_1", JR.i32(this$velocity - value))
}
JR.defineMethod(VelocityWidget.jclass, "jm_reduce_1", VelocityWidget.jvm_reduce_1)

VelocityWidget.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(VelocityWidget.jclass, this, "jm_paintDXY_9", graphics, this$string, 0, this$totalDigits, this$KILOMETERS_PER_HOUR_STR, 0, this$totalChars, this$offset2, this$offset)
}
JR.defineMethod(VelocityWidget.jclass, "jm_paint_1", VelocityWidget.jvm_paint_1)



