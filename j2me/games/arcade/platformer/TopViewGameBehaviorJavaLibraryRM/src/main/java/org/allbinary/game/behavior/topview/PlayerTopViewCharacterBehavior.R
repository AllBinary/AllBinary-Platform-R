# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.behavior.topview

PlayerTopViewCharacterBehavior.jclass <- JR.newClass("PlayerTopViewCharacterBehavior", function() TopViewCharacterBehavior.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PlayerTopViewCharacterBehavior.jclinitDone <- FALSE
PlayerTopViewCharacterBehavior.jclinit <- function() {
    if (!PlayerTopViewCharacterBehavior.jclinitDone) {
        PlayerTopViewCharacterBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PlayerTopViewCharacterBehavior.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
PlayerTopViewCharacterBehavior.jinit_0 <- function(this) {
    TopViewCharacterBehavior.jinit_0(this)
    PlayerTopViewCharacterBehavior.jfields(this)
    invisible(this)
}
PlayerTopViewCharacterBehavior.jnew_0 <- function() { this <- JR.newObject(PlayerTopViewCharacterBehavior.jclass); PlayerTopViewCharacterBehavior.jinit_0(this); this }

PlayerTopViewCharacterBehavior.jvm_terrainEvent_6 <- function(this, layer, direction, x, y, geographicMapInterfaceArray, geographicMapCellPosition) {
        JR.send(TrackingEventHandler.jm_getInstance_0(), "jm_fireEvent_1", JR.send(TrackingEventCircularStaticPool.jm_getInstance_0(), "jm_getNextInstance_1", layer))
}
JR.defineMethod(PlayerTopViewCharacterBehavior.jclass, "jm_terrainEvent_6", PlayerTopViewCharacterBehavior.jvm_terrainEvent_6)

PlayerTopViewCharacterBehavior.jvm_terrainMove_4 <- function(this, layer, geographicMapInterfaceArray, x, y) {
        basicGeographicMapUtil <- BasicGeographicMapUtil.jm_getInstance_0()
        JR.send(basicGeographicMapUtil, "jm_setPosition_3", geographicMapInterfaceArray, x, y)
}
JR.defineMethod(PlayerTopViewCharacterBehavior.jclass, "jm_terrainMove_4", PlayerTopViewCharacterBehavior.jvm_terrainMove_4)

PlayerTopViewCharacterBehavior.jvm_moveIfOnScreen_3 <- function(this, layer, ax, ay) {
}
JR.defineMethod(PlayerTopViewCharacterBehavior.jclass, "jm_moveIfOnScreen_3", PlayerTopViewCharacterBehavior.jvm_moveIfOnScreen_3)

PlayerTopViewCharacterBehavior.jvm_isTiledLayerMoveable_3 <- function(this, terrainTiledLayer, x, y) {
        return((JR.i32(JR.send(terrainTiledLayer, "jm_getXP_0") + JR.send(DisplayInfoSingleton.jm_getInstance_0(), "jm_getLastWidth_0")) < JR.send(terrainTiledLayer, "jm_getWidth_0") || x < 0) && (JR.send(terrainTiledLayer, "jm_getXP_0") > 0 || x > 0))
}
JR.defineMethod(PlayerTopViewCharacterBehavior.jclass, "jm_isTiledLayerMoveable_3", PlayerTopViewCharacterBehavior.jvm_isTiledLayerMoveable_3)



