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

CollidableVehicleBehavior.jclass <- JR.newClass("CollidableVehicleBehavior", function() CollidableDestroyableDamageableBehavior.jclass, function() list(),
    list(totalImpactVelocity = 0, halfImpactVelocityX = 0, halfImpactVelocityY = 0), FALSE)
CollidableVehicleBehavior.jclinitDone <- FALSE
CollidableVehicleBehavior.jclinit <- function() {
    if (!CollidableVehicleBehavior.jclinitDone) {
        CollidableVehicleBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableVehicleBehavior.jfields <- function(this) {
    this$totalImpactVelocity <- 0
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CollidableVehicleBehavior.jinit_1 <- function(this, collidable) {
        CollidableDestroyableDamageableBehavior.jinit_1(this, collidable)
        CollidableVehicleBehavior.jfields(this)
    invisible(this)
}
CollidableVehicleBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(CollidableVehicleBehavior.jclass); CollidableVehicleBehavior.jinit_1(this, jp1); this }

CollidableVehicleBehavior.jvm_collide_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        collisionTypeFactory <- CollisionTypeFactory.jm_getInstance_0()
        collisionType <- JR.send(JR.send(collidableInterfaceCompositeInterface, "jm_getCollidableInferface_0"), "jm_getCollisionTypeWith_1", ownerLayer)
        if (JR.same(collisionType, JR.get(collisionTypeFactory, "PICKUP"))) {
            collidableDestroyableDamageableLayer <- (ownerLayer)
            JR.send(JR.send(collidableDestroyableDamageableLayer, "jm_getPickupBehavior_0"), "jm_doPickupLayer_1", collidableInterfaceCompositeInterface)
        } else if (JR.same(collisionType, JR.get(collisionTypeFactory, "COLLISION"))) {
            JR.sendSuper(CollidableVehicleBehavior.jclass, this, "jm_collide_2", ownerLayer, collidableInterfaceCompositeInterface)
        } else {
            JR.send(this, "jm_collideVehicle_2", ownerLayer, collidableInterfaceCompositeInterface)
        }
}
JR.defineMethod(CollidableVehicleBehavior.jclass, "jm_collide_2", CollidableVehicleBehavior.jvm_collide_2)

CollidableVehicleBehavior.jvm_collideInterface_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        ForcedLogUtil.jm_log_2("Don't Use Interface Version It Is Slower", this)
}
JR.defineMethod(CollidableVehicleBehavior.jclass, "jm_collideInterface_2", CollidableVehicleBehavior.jvm_collideInterface_2)

CollidableVehicleBehavior.jvm_collideVehicle_2 <- function(this, ownerLayer, vehiclePropertiesCompositeInterface) {
        ownerVehicleLayerInterface <- (ownerLayer)
        ownerVehicleProperties <- JR.send(ownerVehicleLayerInterface, "jm_getVehicleProperties_0")
        vehicleProperties <- JR.send(vehiclePropertiesCompositeInterface, "jm_getVehicleProperties_0")
        impactVelocityX <- JR.i32(JR.send(JR.send(JR.send(ownerVehicleProperties, "jm_getVelocityProperties_0"), "jm_getVelocityXBasicDecimalP_0"), "jm_getUnscaled_0") - JR.send(JR.send(JR.send(vehicleProperties, "jm_getVelocityProperties_0"), "jm_getVelocityXBasicDecimalP_0"), "jm_getUnscaled_0"))
        impactVelocityY <- JR.i32(JR.send(JR.send(JR.send(ownerVehicleProperties, "jm_getVelocityProperties_0"), "jm_getVelocityYBasicDecimalP_0"), "jm_getUnscaled_0") - JR.send(JR.send(JR.send(vehicleProperties, "jm_getVelocityProperties_0"), "jm_getVelocityYBasicDecimalP_0"), "jm_getUnscaled_0"))
        if (impactVelocityX != 0) {
            this$halfImpactVelocityX <- (JR.lshr(impactVelocityX, 1))
            JR.send(JR.send(JR.send(ownerVehicleProperties, "jm_getVelocityProperties_0"), "jm_getVelocityXBasicDecimalP_0"), "jm_addlong_1", this$halfImpactVelocityX)
            JR.send(JR.send(JR.send(vehicleProperties, "jm_getVelocityProperties_0"), "jm_getVelocityXBasicDecimalP_0"), "jm_addlong_1", this$halfImpactVelocityX)
        } else {
            invisible(NULL)
        }
        if (impactVelocityY != 0) {
            this$halfImpactVelocityY <- (JR.lshr(impactVelocityY, 1))
            JR.send(JR.send(JR.send(ownerVehicleProperties, "jm_getVelocityProperties_0"), "jm_getVelocityYBasicDecimalP_0"), "jm_addlong_1", this$halfImpactVelocityY)
            JR.send(JR.send(JR.send(vehicleProperties, "jm_getVelocityProperties_0"), "jm_getVelocityXBasicDecimalP_0"), "jm_addlong_1", this$halfImpactVelocityY)
        } else {
            invisible(NULL)
        }
        JR.send(this, "jm_collideFriction_1", ownerVehicleLayerInterface)
        JR.send(this, "jm_collideFriction_1", vehiclePropertiesCompositeInterface)
        this$totalImpactVelocity <- JR.i64(impactVelocityX + impactVelocityY)
}
JR.defineMethod(CollidableVehicleBehavior.jclass, "jm_collideVehicle_2", CollidableVehicleBehavior.jvm_collideVehicle_2)

CollidableVehicleBehavior.jvm_collideFriction_1 <- function(this, vehiclePropertiesCompositeInterface) {
        vehicleFrictionProperties <- JR.send(JR.send(vehiclePropertiesCompositeInterface, "jm_getVehicleProperties_0"), "jm_getVehicleFrictionProperties_0")
        JR.send(JR.send(JR.send(vehiclePropertiesCompositeInterface, "jm_getVehicleProperties_0"), "jm_getVehicleFrictionProperties_0"), "jm_friction_2", JR.send(JR.send(vehiclePropertiesCompositeInterface, "jm_getVehicleProperties_0"), "jm_getVelocityProperties_0"), JR.send(vehicleFrictionProperties, "jm_getCrashFrictionNominator_0"))
}
JR.defineMethod(CollidableVehicleBehavior.jclass, "jm_collideFriction_1", CollidableVehicleBehavior.jvm_collideFriction_1)



