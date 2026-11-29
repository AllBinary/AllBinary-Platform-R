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
# package org.allbinary.game.layer.item

RTSLayerCostAnimation.jclass <- JR.newClass("RTSLayerCostAnimation", function() Animation.jclass, function() list(TechEventListenerInterface.jclass, UpdateMyFontInterface.jclass),
    list(logUtil = NULL, primitiveLongUtil = NULL, DOLLAR = NULL, image = NULL, layerInterfaceFactoryInterface = NULL, myFontProcessor = NULL, costString = NULL, len = 0, adjustedCostX = 0, fontHeight = 0), FALSE)
RTSLayerCostAnimation.jclinitDone <- FALSE
RTSLayerCostAnimation.jclinit <- function() {
    if (!RTSLayerCostAnimation.jclinitDone) {
        RTSLayerCostAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSLayerCostAnimation.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$primitiveLongUtil <- PrimitiveLongUtil.jm_createPowerOfTen_1(10000)
    this$DOLLAR <- "$"
    invisible(NULL)
    invisible(NULL)
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$costString <- JR.get(NullUtil.jm_getInstance_0(), "NULL_CHAR_ARRAY")
    invisible(NULL)
    invisible(NULL)
    this$fontHeight <- 0
    invisible(NULL)
}

RTSLayerCostAnimation.jinit_2 <- function(this, image, layerInterfaceFactoryInterface) {
    Animation.jinit_0(this)
    RTSLayerCostAnimation.jfields(this)
        this$image <- image
        this$layerInterfaceFactoryInterface <- layerInterfaceFactoryInterface
        JR.send(this, "jm_update_0")
    invisible(this)
}
RTSLayerCostAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(RTSLayerCostAnimation.jclass); RTSLayerCostAnimation.jinit_2(this, jp1, jp2); this }

RTSLayerCostAnimation.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$fontHeight <- JR.send(font, "jm_getHeight_0")
        this$adjustedCostX <- JR.send(font, "jm_stringWidth_1", this$DOLLAR)
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(RTSLayerCostAnimation.jclass, "jm_updateMeasurement_1", RTSLayerCostAnimation.jvm_updateMeasurement_1)

RTSLayerCostAnimation.jvm_onEvent_1 <- function(this, event) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(RTSLayerCostAnimation.jclass, "jm_onEvent_1", RTSLayerCostAnimation.jvm_onEvent_1)

RTSLayerCostAnimation.jvm_onTechEvent_1 <- function(this, event) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_update_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "onTechEvent", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(RTSLayerCostAnimation.jclass, "jm_onTechEvent_1", RTSLayerCostAnimation.jvm_onTechEvent_1)

RTSLayerCostAnimation.jvm_update_0 <- function(this) {
        this$len <- 0
        this$costString <- JR.send(this$primitiveLongUtil, "jm_getCharArray_1", JR.send(this$layerInterfaceFactoryInterface, "jm_getCost_0"))
        this$len <- JR.send(this$primitiveLongUtil, "jm_getCurrentTotalDigits_0")
}
JR.defineMethod(RTSLayerCostAnimation.jclass, "jm_update_0", RTSLayerCostAnimation.jvm_update_0)

RTSLayerCostAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.sendSuper(RTSLayerCostAnimation.jclass, this, "jm_paintXY_3", graphics, x, y)
        adjustedCostY <- JR.i32(JR.send(this$image, "jm_getHeight_0") - this$fontHeight)
        xa <- JR.i32(x + 2)
        JR.send(graphics, "jm_drawString_4", this$DOLLAR, xa, JR.i32(y + adjustedCostY), 0)
        JR.send(graphics, "jm_drawChars_6", this$costString, 0, this$len, JR.i32(x + this$adjustedCostX), JR.i32(y + adjustedCostY), 0)
}
JR.defineMethod(RTSLayerCostAnimation.jclass, "jm_paintXY_3", RTSLayerCostAnimation.jvm_paintXY_3)



