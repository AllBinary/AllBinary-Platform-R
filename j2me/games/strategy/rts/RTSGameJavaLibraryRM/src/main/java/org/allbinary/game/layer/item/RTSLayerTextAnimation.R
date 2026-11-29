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

RTSLayerTextAnimation.jclass <- JR.newClass("RTSLayerTextAnimation", function() Animation.jclass, function() list(UpdateMyFontInterface.jclass),
    list(image = NULL, text = NULL, myFontProcessor = NULL, fontHeight = 0), FALSE)
RTSLayerTextAnimation.jclinitDone <- FALSE
RTSLayerTextAnimation.jclinit <- function() {
    if (!RTSLayerTextAnimation.jclinitDone) {
        RTSLayerTextAnimation.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSLayerTextAnimation.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    this$fontHeight <- 0
    invisible(NULL)
}

RTSLayerTextAnimation.jinit_2 <- function(this, text, image) {
    Animation.jinit_0(this)
    RTSLayerTextAnimation.jfields(this)
        this$text <- text
        this$image <- image
    invisible(this)
}
RTSLayerTextAnimation.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(RTSLayerTextAnimation.jclass); RTSLayerTextAnimation.jinit_2(this, jp1, jp2); this }

RTSLayerTextAnimation.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$fontHeight <- JR.send(font, "jm_getHeight_0")
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(RTSLayerTextAnimation.jclass, "jm_updateMeasurement_1", RTSLayerTextAnimation.jvm_updateMeasurement_1)

RTSLayerTextAnimation.jvm_paintXY_3 <- function(this, graphics, x, y) {
        JR.send(this$myFontProcessor, "jm_process_1", graphics)
        JR.sendSuper(RTSLayerTextAnimation.jclass, this, "jm_paintXY_3", graphics, x, y)
        adjustedCostY <- JR.i32(JR.send(this$image, "jm_getHeight_0") - this$fontHeight)
        JR.send(graphics, "jm_drawString_4", this$text, x, JR.i32(y + adjustedCostY), 0)
}
JR.defineMethod(RTSLayerTextAnimation.jclass, "jm_paintXY_3", RTSLayerTextAnimation.jvm_paintXY_3)



