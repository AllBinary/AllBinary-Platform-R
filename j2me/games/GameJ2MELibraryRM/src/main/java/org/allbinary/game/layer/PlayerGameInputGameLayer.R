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
# package org.allbinary.game.layer

PlayerGameInputGameLayer.jclass <- JR.newClass("PlayerGameInputGameLayer", function() AllBinaryGameLayer.jclass, function() list(PlayerGameInputCompositeInterface.jclass),
    list(playerGameInput = NULL), FALSE)
PlayerGameInputGameLayer.jclinitDone <- FALSE
PlayerGameInputGameLayer.jclinit <- function() {
    if (!PlayerGameInputGameLayer.jclinitDone) {
        PlayerGameInputGameLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PlayerGameInputGameLayer.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PlayerGameInputGameLayer.jinit_1 <- function(this, playerInputId) {
        AllBinaryGameLayer.jinit_3(this, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), 0, 0), StaticViewPosition.jnew_3(0, 0, 0))
        PlayerGameInputGameLayer.jfields(this)
        this$playerGameInput <- PlayerGameInput.jnew_3(JR.send(this, "jm_getGameKeyEventList_0"), BasicArrayListD.jnew_0(), playerInputId)
        canvasStrings <- CanvasStrings.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", "Danger Danger Danger: Should Not Be Called Except For Testing Input", this, JR.get(canvasStrings, "PAINT"))
    invisible(this)
}
PlayerGameInputGameLayer.jnew_1 <- function(jp1) { this <- JR.newObject(PlayerGameInputGameLayer.jclass); PlayerGameInputGameLayer.jinit_1(this, jp1); this }

PlayerGameInputGameLayer.jvm_getPlayerGameInput_0 <- function(this) {
        return(this$playerGameInput)
}
JR.defineMethod(PlayerGameInputGameLayer.jclass, "jm_getPlayerGameInput_0", PlayerGameInputGameLayer.jvm_getPlayerGameInput_0)

PlayerGameInputGameLayer.jvm_initInputProcessors_0 <- function(this) {
}
JR.defineMethod(PlayerGameInputGameLayer.jclass, "jm_initInputProcessors_0", PlayerGameInputGameLayer.jvm_initInputProcessors_0)

PlayerGameInputGameLayer.jvm_processInput_1 <- function(this, myManager) {
}
JR.defineMethod(PlayerGameInputGameLayer.jclass, "jm_processInput_1", PlayerGameInputGameLayer.jvm_processInput_1)

PlayerGameInputGameLayer.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(PlayerGameInputGameLayer.jclass, "jm_paint_1", PlayerGameInputGameLayer.jvm_paint_1)



