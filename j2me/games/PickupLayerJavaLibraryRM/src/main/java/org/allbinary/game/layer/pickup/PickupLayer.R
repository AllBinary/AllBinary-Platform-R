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

PickupLayer.jclass <- JR.newClass("PickupLayer", function() MultiPlayerGameLayer.jclass, function() list(PickedUpLayerInterface.jclass, PickupableInterface.jclass),
    list(pickedUpLayerInterfaceFactoryInterface = NULL, destroyed = FALSE, animationInterface = NULL), FALSE)
PickupLayer.jclinitDone <- FALSE
PickupLayer.jclinit <- function() {
    if (!PickupLayer.jclinitDone) {
        PickupLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PickupLayer.jfields <- function(this) {
    this$pickedUpLayerInterfaceFactoryInterface <- CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY()
    invisible(NULL)
    this$animationInterface <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
    invisible(NULL)
}

PickupLayer.jinit_7 <- function(this, name, remoteInfo, total, pickedUpLayerInterfaceFactoryInterface, animationInterface, rectangle, viewPosition) {
        MultiPlayerGameLayer.jinit_5(this, remoteInfo, JR.get(BasicGroupFactory.jm_getInstance_0(), "NONE_ARRAY"), name, rectangle, viewPosition)
        PickupLayer.jfields(this)
        JR.send(this, "jm_setCollidableInferface_1", JR.send(CollidableAlwaysPickupNeverCollideBehaviorFactory.jm_getInstance_0(), "jm_createBehavior_0"))
        JR.send(this, "jm_setLayerWidth_1", 10)
        JR.send(this, "jm_setLayerHeight_1", 10)
        JR.send(this, "jm_init_2", pickedUpLayerInterfaceFactoryInterface, animationInterface)
    invisible(this)
}
PickupLayer.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(PickupLayer.jclass); PickupLayer.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

PickupLayer.jvm_init_2 <- function(this, pickedUpLayerInterfaceFactoryInterface, animationInterface) {
        this$pickedUpLayerInterfaceFactoryInterface <- pickedUpLayerInterfaceFactoryInterface
        this$animationInterface <- animationInterface
        JR.send(this, "jm_setDestroyed_1", FALSE)
}
JR.defineMethod(PickupLayer.jclass, "jm_init_2", PickupLayer.jvm_init_2)

PickupLayer.jvm_initXYZ_3 <- function(this, x, y, z) {
        JR.send(this, "jm_setPosition_3", x, y, z)
}
JR.defineMethod(PickupLayer.jclass, "jm_initXYZ_3", PickupLayer.jvm_initXYZ_3)

PickupLayer.jvm_paint_1 <- function(this, graphics) {
        viewPosition <- JR.send(this, "jm_getViewPosition_0")
        viewX <- JR.send(viewPosition, "jm_getX_0")
        viewY <- JR.send(viewPosition, "jm_getY_0")
        JR.send(this$animationInterface, "jm_paintXY_3", graphics, viewX, viewY)
}
JR.defineMethod(PickupLayer.jclass, "jm_paint_1", PickupLayer.jvm_paint_1)

PickupLayer.jvm_paintThreed_1 <- function(this, graphics) {
        viewPosition <- JR.send(this, "jm_getViewPosition_0")
        viewX <- JR.send(viewPosition, "jm_getX_0")
        viewY <- JR.send(viewPosition, "jm_getY_0")
        JR.send(this$animationInterface, "jm_paintThreedXYZ_4", graphics, viewX, viewY, 3)
}
JR.defineMethod(PickupLayer.jclass, "jm_paintThreed_1", PickupLayer.jvm_paintThreed_1)

PickupLayer.jvm_getPickedUpLayerInterfaceFactoryInterface_0 <- function(this) {
        return(this$pickedUpLayerInterfaceFactoryInterface)
}
JR.defineMethod(PickupLayer.jclass, "jm_getPickedUpLayerInterfaceFactoryInterface_0", PickupLayer.jvm_getPickedUpLayerInterfaceFactoryInterface_0)

PickupLayer.jvm_setPickedUp_0 <- function(this) {
        JR.send(this, "jm_setDestroyed_1", TRUE)
}
JR.defineMethod(PickupLayer.jclass, "jm_setPickedUp_0", PickupLayer.jvm_setPickedUp_0)

PickupLayer.jvm_isDestroyed_0 <- function(this) {
        return(this$destroyed)
}
JR.defineMethod(PickupLayer.jclass, "jm_isDestroyed_0", PickupLayer.jvm_isDestroyed_0)

PickupLayer.jvm_setDestroyed_1 <- function(this, destroyed) {
        this$destroyed <- destroyed
        if (JR.send(this, "jm_isDestroyed_0")) {
            JR.send(DestroyedLayerProcessor.jm_getInstance_0(), "jm_add_1", this)
        }
}
JR.defineMethod(PickupLayer.jclass, "jm_setDestroyed_1", PickupLayer.jvm_setDestroyed_1)

PickupLayer.jvm_damage_2 <- function(this, damage, damageType) {
}
JR.defineMethod(PickupLayer.jclass, "jm_damage_2", PickupLayer.jvm_damage_2)

PickupLayer.jvm_getDamage_1 <- function(this, damageType) {
        return(0)
}
JR.defineMethod(PickupLayer.jclass, "jm_getDamage_1", PickupLayer.jvm_getDamage_1)

PickupLayer.jvm_set_1 <- function(this, gl) {
        openGLSurfaceChangedInterface <- this$animationInterface
        JR.send(openGLSurfaceChangedInterface, "jm_set_1", gl)
}
JR.defineMethod(PickupLayer.jclass, "jm_set_1", PickupLayer.jvm_set_1)



