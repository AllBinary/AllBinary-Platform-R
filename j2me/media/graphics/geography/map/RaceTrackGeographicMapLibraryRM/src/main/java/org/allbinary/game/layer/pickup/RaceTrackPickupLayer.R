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
# package org.allbinary.game.layer.pickup

RaceTrackPickupLayer.jclass <- JR.newClass("RaceTrackPickupLayer", function() PickupLayer.jclass, function() list(),
    list(viewPositionEventHandler = NULL), FALSE)
RaceTrackPickupLayer.jcell_NAME <- NULL
RaceTrackPickupLayer.jclinitDone <- FALSE
RaceTrackPickupLayer.jclinit <- function() {
    if (!RaceTrackPickupLayer.jclinitDone) {
        RaceTrackPickupLayer.jclinitDone <<- TRUE
        RaceTrackPickupLayer.jcell_NAME <<- "RaceTrackPickupLayer"
    }
    invisible(NULL)
}
RaceTrackPickupLayer.jstatic_NAME <- function() { RaceTrackPickupLayer.jclinit(); RaceTrackPickupLayer.jcell_NAME }
RaceTrackPickupLayer.jsetstatic_NAME <- function(jvalue) { RaceTrackPickupLayer.jclinit(); RaceTrackPickupLayer.jcell_NAME <<- jvalue; invisible(jvalue) }

RaceTrackPickupLayer.jfields <- function(this) {
    this$viewPositionEventHandler <- ViewPositionEventHandler.jm_getInstance_0()
    invisible(NULL)
}

RaceTrackPickupLayer.jinit_0 <- function(this) {
        PickupLayer.jinit_7(this, RaceTrackPickupLayer.jstatic_NAME(), RemoteInfo.jstatic_REMOTE_INFO(), 0, CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY(), JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0), Rectangle.jnew_3(JR.get(PointFactory.jm_getInstance_0(), "ZERO_ZERO"), 0, 0), TileLayerPositionIntoViewPosition.jnew_0())
        RaceTrackPickupLayer.jfields(this)
    invisible(this)
}
RaceTrackPickupLayer.jnew_0 <- function() { this <- JR.newObject(RaceTrackPickupLayer.jclass); RaceTrackPickupLayer.jinit_0(this); this }

RaceTrackPickupLayer.jvm_setTiledLayer_1 <- function(this, tiledLayer) {
        viewPosition <- JR.send(this, "jm_getViewPosition_0")
        JR.send(viewPosition, "jm_setTiledLayer_1", tiledLayer)
        JR.send(this$viewPositionEventHandler, "jm_addListener_1", this)
}
JR.defineMethod(RaceTrackPickupLayer.jclass, "jm_setTiledLayer_1", RaceTrackPickupLayer.jvm_setTiledLayer_1)

RaceTrackPickupLayer.jvm_setDestroyed_1 <- function(this, destroyed) {
        JR.sendSuper(RaceTrackPickupLayer.jclass, this, "jm_setDestroyed_1", destroyed)
        if (JR.send(this, "jm_isDestroyed_0")) {
            JR.send(this$viewPositionEventHandler, "jm_removeListener_1", this)
        }
}
JR.defineMethod(RaceTrackPickupLayer.jclass, "jm_setDestroyed_1", RaceTrackPickupLayer.jvm_setDestroyed_1)



