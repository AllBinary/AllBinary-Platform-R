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

CollidableWeaponBehavior.jclass <- JR.newClass("CollidableWeaponBehavior", function() CollidableDestroyableDamageableBehavior.jclass, function() list(),
    list(collided = FALSE, collisionHelper = NULL), FALSE)
CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR <- NULL
CollidableWeaponBehavior.jclinitDone <- FALSE
CollidableWeaponBehavior.jclinit <- function() {
    if (!CollidableWeaponBehavior.jclinitDone) {
        CollidableWeaponBehavior.jclinitDone <<- TRUE
        CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR <- function() { CollidableWeaponBehavior.jclinit(); CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR }
CollidableWeaponBehavior.jsetstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR <- function(jvalue) { CollidableWeaponBehavior.jclinit(); CollidableWeaponBehavior.jcell_NULL_COLLIDABLE_WEAPON_BEHAVIOR <<- jvalue; invisible(jvalue) }

CollidableWeaponBehavior.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CollidableWeaponBehavior.jinit_1 <- function(this, collidable) {
        CollidableDestroyableDamageableBehavior.jinit_1(this, collidable)
        CollidableWeaponBehavior.jfields(this)
        JR.send(this, "jm_setCollided_1", FALSE)
        JR.send(this, "jm_setCollidable_1", TRUE)
        this$collisionHelper <- CollidableHelperFactory.jm_getInstance_0()
    invisible(this)
}
CollidableWeaponBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(CollidableWeaponBehavior.jclass); CollidableWeaponBehavior.jinit_1(this, jp1); this }

CollidableWeaponBehavior.jm_getNullInstance_0 <- function() {
        if (JR.same(CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            CollidableWeaponBehavior.jsetstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR(CollidableWeaponBehavior.jnew_1(FALSE))
        }
        return(CollidableWeaponBehavior.jstatic_NULL_COLLIDABLE_WEAPON_BEHAVIOR())
}

CollidableWeaponBehavior.jvm_init_1 <- function(this, sourceLayerInterface) {
        JR.send(this, "jm_setCollided_1", FALSE)
        JR.send(this$collisionHelper, "jm_setOwnerLayerInterface_1", sourceLayerInterface)
}
JR.defineMethod(CollidableWeaponBehavior.jclass, "jm_init_1", CollidableWeaponBehavior.jvm_init_1)

CollidableWeaponBehavior.jvm_isCollision_2 <- function(this, ownerLayer, collisionLayer) {
        if (JR.send(this$collisionHelper, "jm_isCollidable_1", collisionLayer)) {
            if (!JR.same(JR.aget(JR.send(ownerLayer, "jm_getGroupInterface_0"), 0), JR.aget(JR.send(collisionLayer, "jm_getGroupInterface_0"), 0))) {
                return(JR.sendSuper(CollidableWeaponBehavior.jclass, this, "jm_isCollision_2", ownerLayer, collisionLayer))
            }
        }
        return(FALSE)
}
JR.defineMethod(CollidableWeaponBehavior.jclass, "jm_isCollision_2", CollidableWeaponBehavior.jvm_isCollision_2)

CollidableWeaponBehavior.jvm_collide_2 <- function(this, ownerLayer, collisionLayer) {
        JR.sendSuper(CollidableWeaponBehavior.jclass, this, "jm_collide_2", ownerLayer, collisionLayer)
        this$collided <- TRUE
}
JR.defineMethod(CollidableWeaponBehavior.jclass, "jm_collide_2", CollidableWeaponBehavior.jvm_collide_2)

CollidableWeaponBehavior.jvm_isCollisionInterface_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        if (JR.send(this$collisionHelper, "jm_isCollidable_1", collidableInterfaceCompositeInterface)) {
            layerInterface <- collidableInterfaceCompositeInterface
            if (!JR.same(JR.aget(JR.send(ownerLayer, "jm_getGroupInterface_0"), 0), JR.aget(JR.send(layerInterface, "jm_getGroupInterface_0"), 0))) {
                if (JR.send(this$layerCollisionUtil, "jm_isCollision_2", ownerLayer, layerInterface)) {
                    return(TRUE)
                }
            }
        }
        return(FALSE)
}
JR.defineMethod(CollidableWeaponBehavior.jclass, "jm_isCollisionInterface_2", CollidableWeaponBehavior.jvm_isCollisionInterface_2)

CollidableWeaponBehavior.jvm_collideInterface_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        ownerDamageableInterface <- ownerLayer
        damageableInterface <- collidableInterfaceCompositeInterface
        JR.send(this$damageUtil, "jm_process_2", ownerDamageableInterface, damageableInterface)
        this$collided <- TRUE
}
JR.defineMethod(CollidableWeaponBehavior.jclass, "jm_collideInterface_2", CollidableWeaponBehavior.jvm_collideInterface_2)

CollidableWeaponBehavior.jvm_getCollisionTypeWith_1 <- function(this, layerInterface) {
        return(JR.get(CollisionTypeFactory.jm_getInstance_0(), "COLLISION"))
}
JR.defineMethod(CollidableWeaponBehavior.jclass, "jm_getCollisionTypeWith_1", CollidableWeaponBehavior.jvm_getCollisionTypeWith_1)

CollidableWeaponBehavior.jvm_isCollided_0 <- function(this) {
        return(this$collided)
}
JR.defineMethod(CollidableWeaponBehavior.jclass, "jm_isCollided_0", CollidableWeaponBehavior.jvm_isCollided_0)

CollidableWeaponBehavior.jvm_setCollided_1 <- function(this, collided) {
        this$collided <- collided
}
JR.defineMethod(CollidableWeaponBehavior.jclass, "jm_setCollided_1", CollidableWeaponBehavior.jvm_setCollided_1)



