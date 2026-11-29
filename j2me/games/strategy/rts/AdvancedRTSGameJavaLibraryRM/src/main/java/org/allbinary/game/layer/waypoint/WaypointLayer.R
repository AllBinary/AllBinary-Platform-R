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
# package org.allbinary.game.layer.waypoint

WaypointLayer.jclass <- JR.newClass("WaypointLayer", function() AdvancedRTSGameLayer.jclass, function() list(),
    list(), FALSE)
WaypointLayer.jclinitDone <- FALSE
WaypointLayer.jclinit <- function() {
    if (!WaypointLayer.jclinitDone) {
        WaypointLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WaypointLayer.jfields <- function(this) {
    invisible(NULL)
}

WaypointLayer.jinit_10 <- function(this, remoteInfo, parentLayer, groupInterface, rootName, name, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y) {
        AdvancedRTSGameLayer.jinit_18(this, remoteInfo, parentLayer, AdvancedRTSProperties.jm_createProperties_0(), groupInterface, rootName, name, Health.jnew_1(1000), NullRTSFormInputFactory.jm_getInstance_0(), animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, animationInterfaceFactoryInterface, proceduralAnimationInterfaceFactoryInterface, rectangle, x, y, TileLayerPositionIntoViewPosition.jnew_0())
        WaypointLayer.jfields(this)
        JR.send(this, "jm_setCollidableInferface_1", CollidableWaypointBehavior.jnew_1(TRUE))
        JR.send(JR.send(this, "jm_getWaypointBehavior_0"), "jm_setWaypoint_1", Waypoint.jnew_2(this, AttackSound.jm_getInstance_0()))
        JR.send(this, "jm_setAnimationInterface_1", this$indexedButShouldBeRotationAnimationInterface)
    invisible(this)
}
WaypointLayer.jnew_10 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10) { this <- JR.newObject(WaypointLayer.jclass); WaypointLayer.jinit_10(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9, jp10); this }

WaypointLayer.jvm_construct_1 <- function(this, rtsPlayerLayerInterface) {
        this$percentCompleteP <- 100
        JR.send(this, "jm_initVisibility_1", rtsPlayerLayerInterface)
}
JR.defineMethod(WaypointLayer.jclass, "jm_construct_1", WaypointLayer.jvm_construct_1)

WaypointLayer.jvm_paint_1 <- function(this, graphics) {
        if (JR.send(this, "jm_isVisible_0")) {
            JR.sendSuper(WaypointLayer.jclass, this, "jm_paint_1", graphics)
        }
}
JR.defineMethod(WaypointLayer.jclass, "jm_paint_1", WaypointLayer.jvm_paint_1)

WaypointLayer.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
        jcaught1 <- tryCatch({
            JR.send(this$indexedButShouldBeRotationAnimationInterface, "jm_nextFrame_0")
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "processTick", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(WaypointLayer.jclass, "jm_processTick_1", WaypointLayer.jvm_processTick_1)

WaypointLayer.jvm_damage_2 <- function(this, damage, damageType) {
}
JR.defineMethod(WaypointLayer.jclass, "jm_damage_2", WaypointLayer.jvm_damage_2)

WaypointLayer.jvm_getDamage_1 <- function(this, damageType) {
        return(0)
}
JR.defineMethod(WaypointLayer.jclass, "jm_getDamage_1", WaypointLayer.jvm_getDamage_1)

WaypointLayer.jvm_setDestroyed_1 <- function(this, destroyed) {
        JR.sendSuper(WaypointLayer.jclass, this, "jm_setDestroyed_1", destroyed)
        if (JR.send(this, "jm_isDestroyed_0")) {
            JR.send(WaypointCellPositionHistory.jm_getInstance_0(), "jm_removeLayer_1", this)
        }
}
JR.defineMethod(WaypointLayer.jclass, "jm_setDestroyed_1", WaypointLayer.jvm_setDestroyed_1)

WaypointLayer.jvm_getType_0 <- function(this) {
        return(WaypointLayer.jm_getStaticType_0())
}
JR.defineMethod(WaypointLayer.jclass, "jm_getType_0", WaypointLayer.jvm_getType_0)

WaypointLayer.jm_getStaticType_0 <- function() {
        return(4)
}

WaypointLayer.jvm_isSelfUpgradeable_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(WaypointLayer.jclass, "jm_isSelfUpgradeable_0", WaypointLayer.jvm_isSelfUpgradeable_0)



