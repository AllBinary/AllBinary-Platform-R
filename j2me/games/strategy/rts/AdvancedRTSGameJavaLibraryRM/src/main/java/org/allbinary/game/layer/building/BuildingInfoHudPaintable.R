# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.building

BuildingInfoHudPaintable.jclass <- JR.newClass("BuildingInfoHudPaintable", function() SelectionHudPaintable.jclass, function() list(),
    list(logUtil = NULL, HEALTH = NULL, productivityHud = NULL, efficiencyHud = NULL, healthHud = NULL, maxHealthHud = NULL, rtsLayer = NULL, currentHealth = 0), FALSE)
BuildingInfoHudPaintable.jcell_instance <- NULL
BuildingInfoHudPaintable.jclinitDone <- FALSE
BuildingInfoHudPaintable.jclinit <- function() {
    if (!BuildingInfoHudPaintable.jclinitDone) {
        BuildingInfoHudPaintable.jclinitDone <<- TRUE
        BuildingInfoHudPaintable.jcell_instance <<- BuildingInfoHudPaintable.jnew_0()
    }
    invisible(NULL)
}
BuildingInfoHudPaintable.jstatic_instance <- function() { BuildingInfoHudPaintable.jclinit(); BuildingInfoHudPaintable.jcell_instance }
BuildingInfoHudPaintable.jsetstatic_instance <- function(jvalue) { BuildingInfoHudPaintable.jclinit(); BuildingInfoHudPaintable.jcell_instance <<- jvalue; invisible(jvalue) }

BuildingInfoHudPaintable.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$HEALTH <- "Health:"
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$rtsLayer <- NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()
    this$currentHealth <- 0
    invisible(NULL)
}

BuildingInfoHudPaintable.jinit_0 <- function(this) {
    SelectionHudPaintable.jinit_0(this)
    BuildingInfoHudPaintable.jfields(this)
        numberStringHudFactory <- NumberStringHudFactory.jm_getInstance_0()
        productivityHud <- JR.get(numberStringHudFactory, "NULL_NUMBER_STRING_HUD")
        efficiencyHud <- JR.get(numberStringHudFactory, "NULL_NUMBER_STRING_HUD")
        healthHud <- JR.get(numberStringHudFactory, "NULL_NUMBER_STRING_HUD")
        maxHealthHud <- JR.get(numberStringHudFactory, "NULL_NUMBER_STRING_HUD")
        jcaught1 <- tryCatch({
            basicHudFactory <- BasicHudFactory.jm_getInstance_0()
            basicColor <- JR.send(this, "jm_getBasicColorP_0")
            textX <- this$textX
            y <- this$y
            productivityHud <- BuildingInfoHudPaintable_BuildingNumberHud.jnew_9("Productivity:", 999, basicHudFactory, basicColor, textX, y, 1, 0, TRUE)
            efficiencyHud <- BuildingInfoHudPaintable_BuildingNumberHud.jnew_9("Efficiency:", 999, basicHudFactory, basicColor, textX, y, 2, 0, FALSE)
            healthHud <- BuildingInfoHudPaintable_BuildingNumberHud.jnew_9(this$HEALTH, 99999, basicHudFactory, basicColor, textX, y, 3, 0, TRUE)
            maxHealthHud <- BuildingInfoHudPaintable_BuildingNumberHud.jnew_9("/ ", 99999, basicHudFactory, basicColor, textX, y, 3, JR.i32(JR.length(this$HEALTH) + 1), FALSE)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
        this$productivityHud <- productivityHud
        this$efficiencyHud <- efficiencyHud
        this$healthHud <- healthHud
        this$maxHealthHud <- maxHealthHud
    invisible(this)
}
BuildingInfoHudPaintable.jnew_0 <- function() { this <- JR.newObject(BuildingInfoHudPaintable.jclass); BuildingInfoHudPaintable.jinit_0(this); this }

BuildingInfoHudPaintable.jm_getInstance_0 <- function() {
        return(BuildingInfoHudPaintable.jstatic_instance())
}

BuildingInfoHudPaintable.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        totalLength <- JR.i32(JR.length(this$HEALTH) + JR.send(MathUtil.jm_getInstance_0(), "jm_getTotalDigits_1", this$currentHealth))
        JR.send(this$maxHealthHud, "jm_setX_1", JR.i32(this$textX + MyFontProcessor.jm_defaultStringWidth_2(font, totalLength)))
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(BuildingInfoHudPaintable.jclass, "jm_updateMeasurement_1", BuildingInfoHudPaintable.jvm_updateMeasurement_1)

BuildingInfoHudPaintable.jvm_setBasicColorP_1 <- function(this, basicColor) {
        JR.sendSuper(BuildingInfoHudPaintable.jclass, this, "jm_setBasicColorP_1", basicColor)
        JR.send(this$productivityHud, "jm_setBasicColorP_1", basicColor)
        JR.send(this$efficiencyHud, "jm_setBasicColorP_1", basicColor)
        JR.send(this$healthHud, "jm_setBasicColorP_1", basicColor)
        JR.send(this$maxHealthHud, "jm_setBasicColorP_1", basicColor)
}
JR.defineMethod(BuildingInfoHudPaintable.jclass, "jm_setBasicColorP_1", BuildingInfoHudPaintable.jvm_setBasicColorP_1)

BuildingInfoHudPaintable.jvm_paint_1 <- function(this, graphics) {
        JR.sendSuper(BuildingInfoHudPaintable.jclass, this, "jm_paint_1", graphics)
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.send(this$productivityHud, "jm_paint_1", graphics)
        JR.send(this$efficiencyHud, "jm_paint_1", graphics)
        JR.send(this$healthHud, "jm_paint_1", graphics)
        JR.send(this$maxHealthHud, "jm_paint_1", graphics)
        JR.send(JR.send(this, "jm_getAnimationInterface_0"), "jm_paintXY_3", graphics, this$imageX, this$y)
}
JR.defineMethod(BuildingInfoHudPaintable.jclass, "jm_paint_1", BuildingInfoHudPaintable.jvm_paint_1)

BuildingInfoHudPaintable.jvm_updateSelectionInfo_0 <- function(this) {
        buildingLayer <- this$rtsLayer
        JR.send(this, "jm_setName_1", JR.send(buildingLayer, "jm_getName_0"))
        JR.send(this, "jm_setAnimationInterface_1", JR.send(buildingLayer, "jm_getVerticleBuildAnimationInterface_0"))
        JR.send(this$productivityHud, "jm_set_1", JR.send(buildingLayer, "jm_getProductivity_0"))
        JR.send(this$efficiencyHud, "jm_set_1", JR.idiv(JR.send(buildingLayer, "jm_getEfficiency_0"), 100))
        this$currentHealth <- JR.send(JR.send(buildingLayer, "jm_getHealthInterface_0"), "jm_getHealth_0")
        JR.send(this$healthHud, "jm_set_1", this$currentHealth)
        this$myFontProcessor <- this$updateMyFontProcessor
        JR.send(this$maxHealthHud, "jm_set_1", JR.send(JR.send(buildingLayer, "jm_getHealthInterface_0"), "jm_getMaxHealth_0"))
}
JR.defineMethod(BuildingInfoHudPaintable.jclass, "jm_updateSelectionInfo_0", BuildingInfoHudPaintable.jvm_updateSelectionInfo_0)

BuildingInfoHudPaintable.jvm_setRtsLayer_1 <- function(this, rtsLayer) {
        this$rtsLayer <- rtsLayer
}
JR.defineMethod(BuildingInfoHudPaintable.jclass, "jm_setRtsLayer_1", BuildingInfoHudPaintable.jvm_setRtsLayer_1)

BuildingInfoHudPaintable_BuildingNumberHud.jclass <- JR.newClass("BuildingInfoHudPaintable_BuildingNumberHud", function() NumberStringHud.jclass, function() list(),
    list(baseTextX = 0, baseY = 0, row = 0, prefixLength = 0, positionBeforeMeasurement = FALSE), FALSE)
BuildingInfoHudPaintable_BuildingNumberHud.jclinitDone <- FALSE
BuildingInfoHudPaintable_BuildingNumberHud.jclinit <- function() {
    if (!BuildingInfoHudPaintable_BuildingNumberHud.jclinitDone) {
        BuildingInfoHudPaintable_BuildingNumberHud.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BuildingInfoHudPaintable_BuildingNumberHud.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BuildingInfoHudPaintable_BuildingNumberHud.jinit_9 <- function(this, label, maximum, basicHudFactory, basicColor, baseTextX, baseY, row, prefixLength, positionBeforeMeasurement) {
            NumberStringHud.jinit_6(this, label, maximum, JR.get(basicHudFactory, "ABSOLUTE"), JR.get(basicHudFactory, "HORIZONTAL"), 0, basicColor)
            BuildingInfoHudPaintable_BuildingNumberHud.jfields(this)
            this$baseTextX <- baseTextX
            this$baseY <- baseY
            this$row <- row
            this$prefixLength <- prefixLength
            this$positionBeforeMeasurement <- positionBeforeMeasurement
        invisible(this)
}
BuildingInfoHudPaintable_BuildingNumberHud.jnew_9 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9) { this <- JR.newObject(BuildingInfoHudPaintable_BuildingNumberHud.jclass); BuildingInfoHudPaintable_BuildingNumberHud.jinit_9(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9); this }

BuildingInfoHudPaintable_BuildingNumberHud.jvm_updateMeasurement_1 <- function(this, graphics) {
            if (!this$positionBeforeMeasurement) {
                JR.sendSuper(BuildingInfoHudPaintable_BuildingNumberHud.jclass, this, "jm_updateMeasurement_1", graphics)
            }
            font <- JR.send(graphics, "jm_getFont_0")
            this$updateMaxWidth <- JR.i32(this$baseTextX + JR.imul(this$prefixLength, JR.send(font, "jm_getHeight_0")))
            this$updateMaxHeight <- JR.i32(this$baseY + JR.imul(this$row, JR.send(font, "jm_getHeight_0")))
            if (this$positionBeforeMeasurement) {
                JR.sendSuper(BuildingInfoHudPaintable_BuildingNumberHud.jclass, this, "jm_updateMeasurement_1", graphics)
            }
}
JR.defineMethod(BuildingInfoHudPaintable_BuildingNumberHud.jclass, "jm_updateMeasurement_1", BuildingInfoHudPaintable_BuildingNumberHud.jvm_updateMeasurement_1)




