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
# package org.allbinary.game.layer

TechnologyRTSInterfaceImageItem.jclass <- JR.newClass("TechnologyRTSInterfaceImageItem", function() ABCustomImageItem.jclass, function() list(UpdateMyFontInterface.jclass),
    list(rtsInterface = NULL, primitiveLongUtil = NULL, LEVEL = NULL, COST = NULL, DOLLAR = NULL, myFontProcessor = NULL, costString = NULL, costLength = 0, levelString = NULL, levelLength = 0, adjustedCostLabelY = 0, adjustedCostX = 0, adjustedCostY = 0, adjustedLevelX = 0, adjustedLevelY = 0), FALSE)
TechnologyRTSInterfaceImageItem.jclinitDone <- FALSE
TechnologyRTSInterfaceImageItem.jclinit <- function() {
    if (!TechnologyRTSInterfaceImageItem.jclinitDone) {
        TechnologyRTSInterfaceImageItem.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TechnologyRTSInterfaceImageItem.jfields <- function(this) {
    invisible(NULL)
    this$primitiveLongUtil <- PrimitiveLongUtil.jm_createPowerOfTen_1(10000)
    this$LEVEL <- "Level"
    this$COST <- "Cost"
    this$DOLLAR <- "$"
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$costString <- JR.send(CharArrayFactory.jm_getInstance_0(), "jm_getZeroCharArray_0")
    invisible(NULL)
    this$levelString <- JR.send(CharArrayFactory.jm_getInstance_0(), "jm_getZeroCharArray_0")
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

TechnologyRTSInterfaceImageItem.jinit_6 <- function(this, label, img, layout, altText, basicColor, rtsInterface) {
        ABCustomImageItem.jinit_6(this, label, img, layout, altText, basicColor, 0)
        TechnologyRTSInterfaceImageItem.jfields(this)
        this$rtsInterface <- rtsInterface
        JR.send(this, "jm_update_0")
    invisible(this)
}
TechnologyRTSInterfaceImageItem.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(TechnologyRTSInterfaceImageItem.jclass); TechnologyRTSInterfaceImageItem.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

TechnologyRTSInterfaceImageItem.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        fontHeight <- JR.send(font, "jm_getHeight_0")
        imageHeight <- 0
        image <- JR.send(this, "jm_getImage_0")
        if (!JR.same(image, NullImage.jstatic_NULL_IMAGE())) {
            imageHeight <- JR.send(image, "jm_getHeight_0")
        }
        this$adjustedCostLabelY <- JR.i32(JR.i32(JR.i32(-this$yOffset) + imageHeight) - (JR.imul(3, fontHeight)))
        this$adjustedCostY <- JR.i32(JR.i32(JR.i32(-this$yOffset) + imageHeight) - (JR.imul(2, fontHeight)))
        this$adjustedCostX <- JR.i32(2 + (JR.imul(JR.length(this$DOLLAR), (JR.i32(fontHeight - 1)))))
        this$adjustedLevelY <- JR.i32(JR.i32(JR.i32(-this$yOffset) + imageHeight) - fontHeight)
        this$adjustedLevelX <- JR.i32(2 + (JR.imul(JR.length(this$LEVEL), (JR.i32(fontHeight - 1)))))
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(TechnologyRTSInterfaceImageItem.jclass, "jm_updateMeasurement_1", TechnologyRTSInterfaceImageItem.jvm_updateMeasurement_1)

TechnologyRTSInterfaceImageItem.jvm_getRtsInterface_0 <- function(this) {
        return(this$rtsInterface)
}
JR.defineMethod(TechnologyRTSInterfaceImageItem.jclass, "jm_getRtsInterface_0", TechnologyRTSInterfaceImageItem.jvm_getRtsInterface_0)

TechnologyRTSInterfaceImageItem.jvm_update_0 <- function(this) {
        this$costString <- JR.send(this$primitiveLongUtil, "jm_getCharArray_1", JR.send(JR.send(this, "jm_getRtsInterface_0"), "jm_getUpgradeCost_0"))
        this$levelString <- JR.send(this$primitiveLongUtil, "jm_getCharArray_1", JR.send(JR.send(this, "jm_getRtsInterface_0"), "jm_getLevel_0"))
}
JR.defineMethod(TechnologyRTSInterfaceImageItem.jclass, "jm_update_0", TechnologyRTSInterfaceImageItem.jvm_update_0)

TechnologyRTSInterfaceImageItem.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.sendSuper(TechnologyRTSInterfaceImageItem.jclass, this, "jm_paintXY_3", graphics, x, y)
        xa <- JR.i32(x + 2)
        JR.send(graphics, "jm_drawString_4", this$COST, xa, JR.i32(y + this$adjustedCostLabelY), 0)
        JR.send(graphics, "jm_drawString_4", this$DOLLAR, xa, JR.i32(y + this$adjustedCostY), 0)
        JR.send(graphics, "jm_drawChars_6", this$costString, 0, this$costLength, JR.i32(x + this$adjustedCostX), JR.i32(y + this$adjustedCostY), 0)
        JR.send(graphics, "jm_drawString_4", this$LEVEL, xa, JR.i32(y + this$adjustedLevelY), 0)
        JR.send(graphics, "jm_drawChars_6", this$levelString, 0, this$levelLength, JR.i32(x + this$adjustedLevelX), JR.i32(y + this$adjustedLevelY), 0)
}
JR.defineMethod(TechnologyRTSInterfaceImageItem.jclass, "jm_paintXY_3", TechnologyRTSInterfaceImageItem.jvm_paintXY_3)



