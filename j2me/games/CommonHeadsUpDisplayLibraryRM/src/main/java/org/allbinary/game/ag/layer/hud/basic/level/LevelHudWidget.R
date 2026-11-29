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
# package org.allbinary.game.ag.layer.hud.basic.level

LevelHudWidget.jclass <- JR.newClass("LevelHudWidget", function() BasicHud.jclass, function() list(PaintableInterface.jclass),
    list(level = 0, maxlevel = 0, levelString = NULL, levelNumberCharArray = NULL, levelNumberTotalDigits = 0, offset = 0, primitiveLongUtil = NULL), FALSE)
LevelHudWidget.jclinitDone <- FALSE
LevelHudWidget.jclinit <- function() {
    if (!LevelHudWidget.jclinitDone) {
        LevelHudWidget.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LevelHudWidget.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$levelNumberCharArray <- JR.get(NullUtil.jm_getInstance_0(), "NULL_CHAR_ARRAY")
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

LevelHudWidget.jinit_3 <- function(this, maxlevel, location, direction) {
        BasicHud.jinit_4(this, location, direction, 2, JR.get(BasicColorFactory.jm_getInstance_0(), "GREY"))
        LevelHudWidget.jfields(this)
        this$primitiveLongUtil <- PrimitiveLongUtil.jm_createPowerOfTen_1(1000)
        LEVEL <- "Lv "
        this$levelString <- JR.toCharArray(LEVEL)
        this$maxlevel <- maxlevel
        this$level <- maxlevel
        JR.send(this, "jm_update_0")
        this$updateMaxHeight <- 14
    invisible(this)
}
LevelHudWidget.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(LevelHudWidget.jclass); LevelHudWidget.jinit_3(this, jp1, jp2, jp3); this }

LevelHudWidget.jm_createHud_3 <- function(maxlevel, location, direction) {
        return(LevelHudWidget.jnew_3(maxlevel, location, direction))
}

LevelHudWidget.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$updateMaxWidth <- JR.imul(JR.send(font, "jm_getSize_0"), 4)
        this$offset <- JR.i32(JR.send(font, "jm_charsWidth_3", this$levelString, 0, JR.alength(this$levelString)) + JR.send(font, "jm_getSize_0"))
        JR.sendSuper(LevelHudWidget.jclass, this, "jm_updateMeasurement_1", graphics)
}
JR.defineMethod(LevelHudWidget.jclass, "jm_updateMeasurement_1", LevelHudWidget.jvm_updateMeasurement_1)

LevelHudWidget.jvm_update_0 <- function(this) {
        this$levelNumberCharArray <- JR.send(this$primitiveLongUtil, "jm_getCharArray_1", this$level)
        this$levelNumberTotalDigits <- JR.send(this$primitiveLongUtil, "jm_getCurrentTotalDigits_0")
}
JR.defineMethod(LevelHudWidget.jclass, "jm_update_0", LevelHudWidget.jvm_update_0)

LevelHudWidget.jvm_setLevel_1 <- function(this, level) {
        this$level <- level
        JR.send(this, "jm_update_0")
}
JR.defineMethod(LevelHudWidget.jclass, "jm_setLevel_1", LevelHudWidget.jvm_setLevel_1)

LevelHudWidget.jvm_nextLevel_0 <- function(this) {
        this$level <- JR.i32(this$level + 1)
        JR.send(this, "jm_update_0")
}
JR.defineMethod(LevelHudWidget.jclass, "jm_nextLevel_0", LevelHudWidget.jvm_nextLevel_0)

LevelHudWidget.jvm_previousLevel_0 <- function(this) {
        this$level <- JR.i32(this$level - 1)
        if (this$level < 0) {
            this$level <- 0
        }
        JR.send(this, "jm_update_0")
}
JR.defineMethod(LevelHudWidget.jclass, "jm_previousLevel_0", LevelHudWidget.jvm_previousLevel_0)

LevelHudWidget.jvm_isComplete_0 <- function(this) {
        if (this$level <= this$maxlevel) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(LevelHudWidget.jclass, "jm_isComplete_0", LevelHudWidget.jvm_isComplete_0)

LevelHudWidget.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(LevelHudWidget.jclass, this, "jm_paintDX_8", graphics, this$levelString, 0, JR.alength(this$levelString), this$levelNumberCharArray, 0, this$levelNumberTotalDigits, this$offset)
}
JR.defineMethod(LevelHudWidget.jclass, "jm_paint_1", LevelHudWidget.jvm_paint_1)

LevelHudWidget.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(LevelHudWidget.jclass, "jm_paintThreed_1", LevelHudWidget.jvm_paintThreed_1)



