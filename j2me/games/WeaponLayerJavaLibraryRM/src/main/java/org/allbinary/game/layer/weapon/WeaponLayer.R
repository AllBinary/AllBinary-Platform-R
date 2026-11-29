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
# package org.allbinary.game.layer.weapon

WeaponLayer.jclass <- JR.newClass("WeaponLayer", function() MultiPlayerGameLayer.jclass, function() list(TickableInterface.jclass),
    list(animationInterface = NULL, initAnimationInterface = NULL, destroyedAnimationInterface = NULL, sourceLayerInterface = NULL, totalDamage = 0, initDamage = 0, destroyed = FALSE, scoreableInterface = NULL, movement = NULL, weaponProperties = NULL, multiPlayerType = 0, collidableWeaponBehavior = NULL), FALSE)
WeaponLayer.jclinitDone <- FALSE
WeaponLayer.jclinit <- function() {
    if (!WeaponLayer.jclinitDone) {
        WeaponLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WeaponLayer.jfields <- function(this) {
    this$animationInterface <- JR.send(NullAnimationFactory.jm_getFactoryInstance_0(), "jm_getInstance_1", 0)
    invisible(NULL)
    invisible(NULL)
    this$sourceLayerInterface <- AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()
    invisible(NULL)
    invisible(NULL)
    this$destroyed <- TRUE
    this$scoreableInterface <- NoScoreable.jm_getInstance_0()
    invisible(NULL)
    this$weaponProperties <- WeaponProperties.jstatic_NULL_WEAPON_PROPERTIES()
    invisible(NULL)
    this$collidableWeaponBehavior <- CollidableWeaponBehavior.jm_getNullInstance_0()
    invisible(NULL)
}

WeaponLayer.jinit_8 <- function(this, name, remoteInfo, multiPlayerType, movement, animationInterface, destroyedAnimationInterface, rectangle, viewPosition) {
        MultiPlayerGameLayer.jinit_5(this, remoteInfo, JR.get(BasicGroupFactory.jm_getInstance_0(), "NONE_ARRAY"), name, rectangle, viewPosition)
        WeaponLayer.jfields(this)
        this$initAnimationInterface <- animationInterface
        JR.send(this, "jm_setAnimationInterface_1", animationInterface)
        this$destroyedAnimationInterface <- destroyedAnimationInterface
        this$movement <- movement
        this$multiPlayerType <- multiPlayerType
    invisible(this)
}
WeaponLayer.jnew_8 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) { this <- JR.newObject(WeaponLayer.jclass); WeaponLayer.jinit_8(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8); this }

WeaponLayer.jvm_setCollidableInferface_1 <- function(this, collidableInferface) {
        JR.sendSuper(WeaponLayer.jclass, this, "jm_setCollidableInferface_1", collidableInferface)
        this$collidableWeaponBehavior <- JR.send(this, "jm_getCollidableInferface_0")
}
JR.defineMethod(WeaponLayer.jclass, "jm_setCollidableInferface_1", WeaponLayer.jvm_setCollidableInferface_1)

WeaponLayer.jvm_initXYZ_3 <- function(this, x, y, z) {
        this$x <- x
        this$y <- y
        this$z <- z
}
JR.defineMethod(WeaponLayer.jclass, "jm_initXYZ_3", WeaponLayer.jvm_initXYZ_3)

WeaponLayer.jvm_init_5 <- function(this, sourceLayerInterface, angle, otherAngle, weaponProperties, scoreable) {
        JR.send(this, "jm_setWeaponPropertiesP_1", weaponProperties)
        JR.send(this, "jm_setReadyForExplosion_1", FALSE)
        JR.send(this, "jm_setAnimationInterface_1", JR.send(this, "jm_getInitAnimationInterfaceP_0"))
        JR.send(this, "jm_setOwnerLayerInterface_1", sourceLayerInterface)
        JR.send(this$collidableWeaponBehavior, "jm_init_1", sourceLayerInterface)
        JR.send(this, "jm_setGroupInterfaces_0")
        if (!is.null(scoreable)) {
            this$scoreableInterface <- scoreable
        }
        this$totalDamage <- 0
        this$initDamage <- JR.send(weaponProperties, "jm_getDamage_0")
        JR.send(this, "jm_setDestroyed_1", FALSE)
        JR.send(this$movement, "jm_init_3", JR.send(weaponProperties, "jm_getSpeed_0"), angle, otherAngle)
}
JR.defineMethod(WeaponLayer.jclass, "jm_init_5", WeaponLayer.jvm_init_5)

WeaponLayer.jvm_setGroupInterfaces_0 <- function(this) {
        basicGroupFactory <- BasicGroupFactory.jm_getInstance_0()
        if (JR.same(JR.aget(JR.send(this$sourceLayerInterface, "jm_getGroupInterface_0"), 0), JR.get(basicGroupFactory, "ENEMY"))) {
            JR.send(this, "jm_setGroupInterface_1", JR.get(basicGroupFactory, "ENEMY_ARRAY"))
        } else {
            JR.send(this, "jm_setGroupInterface_1", JR.send(this$sourceLayerInterface, "jm_getGroupInterface_0"))
        }
}
JR.defineMethod(WeaponLayer.jclass, "jm_setGroupInterfaces_0", WeaponLayer.jvm_setGroupInterfaces_0)

WeaponLayer.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
        if (JR.send(this, "jm_isExhausted_0") && !JR.send(this, "jm_isDestroyed_0")) {
            if (JR.send(this, "jm_isReadyForExplosion_0")) {
                indexedAnimationInterface <- JR.send(this, "jm_getAnimationInterface_0")
                currentFrame <- JR.send(indexedAnimationInterface, "jm_getFrame_0")
                if (currentFrame < JR.i32(JR.send(indexedAnimationInterface, "jm_getAnimationSize_0") - 1)) {
                    JR.send(indexedAnimationInterface, "jm_nextFrame_0")
                } else {
                    JR.send(this, "jm_setDestroyed_1", TRUE)
                }
            } else {
                collidableWeaponBehavior <- JR.send(this, "jm_getCollidableInferface_0")
                if (JR.send(collidableWeaponBehavior, "jm_isCollided_0")) {
                    JR.send(this, "jm_setAnimationInterface_1", this$destroyedAnimationInterface)
                    JR.send(JR.send(this, "jm_getMovement_0"), "jm_stop_0")
                    JR.send(this, "jm_setReadyForExplosion_1", TRUE)
                } else {
                    JR.send(this, "jm_setDestroyed_1", TRUE)
                }
            }
        }
        JR.send(this$movement, "jm_process_1", this)
        this$totalDamage <- JR.i32(this$totalDamage + (JR.send(this$weaponProperties, "jm_getDissipation_0")))
}
JR.defineMethod(WeaponLayer.jclass, "jm_processTick_1", WeaponLayer.jvm_processTick_1)

WeaponLayer.jvm_isDestroyed_0 <- function(this) {
        return(this$destroyed)
}
JR.defineMethod(WeaponLayer.jclass, "jm_isDestroyed_0", WeaponLayer.jvm_isDestroyed_0)

WeaponLayer.jvm_damage_2 <- function(this, damage, damageType) {
        this$totalDamage <- JR.i32(this$totalDamage + (JR.imul(damage, damage)))
}
JR.defineMethod(WeaponLayer.jclass, "jm_damage_2", WeaponLayer.jvm_damage_2)

WeaponLayer.jvm_givePoints_1 <- function(this, total) {
        JR.send(this$scoreableInterface, "jm_addPoints_1", JR.imul(JR.send(GameConfigurationUtil.jm_getInstance_0(), "jm_getCompetitionValue_0"), total))
}
JR.defineMethod(WeaponLayer.jclass, "jm_givePoints_1", WeaponLayer.jvm_givePoints_1)

WeaponLayer.jvm_isExhausted_0 <- function(this) {
        if (this$totalDamage > JR.send(this, "jm_getInitDamage_0") || this$totalDamage < 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(WeaponLayer.jclass, "jm_isExhausted_0", WeaponLayer.jvm_isExhausted_0)

WeaponLayer.jvm_getDamage_1 <- function(this, damageType) {
        if (!JR.send(this, "jm_isExhausted_0")) {
            total <- JR.i32(JR.send(this, "jm_getInitDamage_0") - this$totalDamage)
            JR.send(this, "jm_givePoints_1", total)
            return(total)
        }
        return(0)
}
JR.defineMethod(WeaponLayer.jclass, "jm_getDamage_1", WeaponLayer.jvm_getDamage_1)

WeaponLayer.jvm_setDestroyed_1 <- function(this, destroyed) {
        this$destroyed <- destroyed
        if (JR.send(this, "jm_isDestroyed_0")) {
            this$scoreableInterface <- NoScoreable.jm_getInstance_0()
            JR.send(DestroyedLayerProcessor.jm_getInstance_0(), "jm_add_1", this)
        }
}
JR.defineMethod(WeaponLayer.jclass, "jm_setDestroyed_1", WeaponLayer.jvm_setDestroyed_1)

WeaponLayer.jvm_getInitDamage_0 <- function(this) {
        return(this$initDamage)
}
JR.defineMethod(WeaponLayer.jclass, "jm_getInitDamage_0", WeaponLayer.jvm_getInitDamage_0)

WeaponLayer.jvm_setAnimationInterface_1 <- function(this, animationInterface) {
        this$animationInterface <- animationInterface
}
JR.defineMethod(WeaponLayer.jclass, "jm_setAnimationInterface_1", WeaponLayer.jvm_setAnimationInterface_1)

WeaponLayer.jvm_getAnimationInterface_0 <- function(this) {
        return(this$animationInterface)
}
JR.defineMethod(WeaponLayer.jclass, "jm_getAnimationInterface_0", WeaponLayer.jvm_getAnimationInterface_0)

WeaponLayer.jvm_getInitAnimationInterfaceP_0 <- function(this) {
        return(this$initAnimationInterface)
}
JR.defineMethod(WeaponLayer.jclass, "jm_getInitAnimationInterfaceP_0", WeaponLayer.jvm_getInitAnimationInterfaceP_0)

WeaponLayer.jvm_setInitAnimationInterfaceP_1 <- function(this, initAnimationInterface) {
        this$initAnimationInterface <- initAnimationInterface
}
JR.defineMethod(WeaponLayer.jclass, "jm_setInitAnimationInterfaceP_1", WeaponLayer.jvm_setInitAnimationInterfaceP_1)

WeaponLayer.jvm_getDestroyedAnimationInterface_0 <- function(this) {
        return(this$destroyedAnimationInterface)
}
JR.defineMethod(WeaponLayer.jclass, "jm_getDestroyedAnimationInterface_0", WeaponLayer.jvm_getDestroyedAnimationInterface_0)

WeaponLayer.jvm_getOwnerLayerInterface_0 <- function(this) {
        return(this$sourceLayerInterface)
}
JR.defineMethod(WeaponLayer.jclass, "jm_getOwnerLayerInterface_0", WeaponLayer.jvm_getOwnerLayerInterface_0)

WeaponLayer.jvm_setOwnerLayerInterface_1 <- function(this, sourceLayerInterface) {
        this$sourceLayerInterface <- sourceLayerInterface
}
JR.defineMethod(WeaponLayer.jclass, "jm_setOwnerLayerInterface_1", WeaponLayer.jvm_setOwnerLayerInterface_1)

WeaponLayer.jvm_paint_1 <- function(this, graphics) {
        viewPosition <- JR.send(this, "jm_getViewPosition_0")
        JR.send(this$animationInterface, "jm_paintXY_3", graphics, JR.i32(JR.send(viewPosition, "jm_getX_0") - JR.send(this, "jm_getHalfWidth_0")), JR.i32(JR.send(viewPosition, "jm_getY_0") - JR.send(this, "jm_getHalfHeight_0")))
}
JR.defineMethod(WeaponLayer.jclass, "jm_paint_1", WeaponLayer.jvm_paint_1)

WeaponLayer.jvm_paintThreed_1 <- function(this, graphics) {
        viewPosition <- JR.send(this, "jm_getViewPosition_0")
        JR.send(this$animationInterface, "jm_paintThreedXYZ_4", graphics, JR.i32(JR.send(viewPosition, "jm_getX_0") - JR.send(this, "jm_getHalfWidth_0")), JR.i32(JR.send(viewPosition, "jm_getY_0") - JR.send(this, "jm_getHalfHeight_0")), JR.i32(JR.send(viewPosition, "jm_getZ_0") - JR.send(this, "jm_getHalfDepth_0")))
}
JR.defineMethod(WeaponLayer.jclass, "jm_paintThreed_1", WeaponLayer.jvm_paintThreed_1)

WeaponLayer.jvm_getMovement_0 <- function(this) {
        return(this$movement)
}
JR.defineMethod(WeaponLayer.jclass, "jm_getMovement_0", WeaponLayer.jvm_getMovement_0)

WeaponLayer.jvm_setMovement_1 <- function(this, movement) {
        this$movement <- movement
}
JR.defineMethod(WeaponLayer.jclass, "jm_setMovement_1", WeaponLayer.jvm_setMovement_1)

WeaponLayer.jvm_getType_0 <- function(this) {
        return(WeaponLayer.jm_getStaticType_0())
}
JR.defineMethod(WeaponLayer.jclass, "jm_getType_0", WeaponLayer.jvm_getType_0)

WeaponLayer.jm_getStaticType_0 <- function() {
        return(0)
}

WeaponLayer.jvm_getMultiPlayerType_0 <- function(this) {
        return(this$multiPlayerType)
}
JR.defineMethod(WeaponLayer.jclass, "jm_getMultiPlayerType_0", WeaponLayer.jvm_getMultiPlayerType_0)

WeaponLayer.jvm_setWeaponPropertiesP_1 <- function(this, weaponProperties) {
        this$weaponProperties <- weaponProperties
}
JR.defineMethod(WeaponLayer.jclass, "jm_setWeaponPropertiesP_1", WeaponLayer.jvm_setWeaponPropertiesP_1)

WeaponLayer.jvm_getWeaponPropertiesP_0 <- function(this) {
        return(this$weaponProperties)
}
JR.defineMethod(WeaponLayer.jclass, "jm_getWeaponPropertiesP_0", WeaponLayer.jvm_getWeaponPropertiesP_0)

WeaponLayer.jvm_implmentsTickableInterface_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(WeaponLayer.jclass, "jm_implmentsTickableInterface_0", WeaponLayer.jvm_implmentsTickableInterface_0)

WeaponLayer.jvm_set_1 <- function(this, gl) {
        JR.send(this$initAnimationInterface, "jm_set_1", gl)
}
JR.defineMethod(WeaponLayer.jclass, "jm_set_1", WeaponLayer.jvm_set_1)



