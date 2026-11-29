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

CollidableDamageWeaponBehavior.jclass <- JR.newClass("CollidableDamageWeaponBehavior", function() CollidableDestroyableDamageableBehavior.jclass, function() list(),
    list(collided = FALSE, collisionHelper = NULL), FALSE)
CollidableDamageWeaponBehavior.jclinitDone <- FALSE
CollidableDamageWeaponBehavior.jclinit <- function() {
    if (!CollidableDamageWeaponBehavior.jclinitDone) {
        CollidableDamageWeaponBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableDamageWeaponBehavior.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

CollidableDamageWeaponBehavior.jinit_1 <- function(this, collidable) {
        CollidableDestroyableDamageableBehavior.jinit_1(this, collidable)
        CollidableDamageWeaponBehavior.jfields(this)
        JR.send(this, "jm_setCollided_1", FALSE)
        JR.send(this, "jm_setCollidable_1", TRUE)
        this$collisionHelper <- CollidableHelperFactory.jm_getInstance_0()
    invisible(this)
}
CollidableDamageWeaponBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(CollidableDamageWeaponBehavior.jclass); CollidableDamageWeaponBehavior.jinit_1(this, jp1); this }

CollidableDamageWeaponBehavior.jvm_init_1 <- function(this, sourceLayerInterface) {
        JR.send(this, "jm_setCollided_1", FALSE)
        JR.send(this$collisionHelper, "jm_setOwnerLayerInterface_1", sourceLayerInterface)
}
JR.defineMethod(CollidableDamageWeaponBehavior.jclass, "jm_init_1", CollidableDamageWeaponBehavior.jvm_init_1)

CollidableDamageWeaponBehavior.jvm_isCollision_2 <- function(this, ownerLayer, collisionLayer) {
        if (JR.send(this$collisionHelper, "jm_isCollidable_1", collisionLayer)) {
            if (!JR.same(JR.aget(JR.send(ownerLayer, "jm_getGroupInterface_0"), 0), JR.aget(JR.send(collisionLayer, "jm_getGroupInterface_0"), 0))) {
                return(JR.sendSuper(CollidableDamageWeaponBehavior.jclass, this, "jm_isCollision_2", ownerLayer, collisionLayer))
            }
        }
        return(FALSE)
}
JR.defineMethod(CollidableDamageWeaponBehavior.jclass, "jm_isCollision_2", CollidableDamageWeaponBehavior.jvm_isCollision_2)

CollidableDamageWeaponBehavior.jvm_collide_2 <- function(this, ownerLayer, collisionLayer) {
        JR.sendSuper(CollidableDamageWeaponBehavior.jclass, this, "jm_collide_2", ownerLayer, collisionLayer)
        this$collided <- TRUE
}
JR.defineMethod(CollidableDamageWeaponBehavior.jclass, "jm_collide_2", CollidableDamageWeaponBehavior.jvm_collide_2)

CollidableDamageWeaponBehavior.jvm_isCollisionInterface_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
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
JR.defineMethod(CollidableDamageWeaponBehavior.jclass, "jm_isCollisionInterface_2", CollidableDamageWeaponBehavior.jvm_isCollisionInterface_2)

CollidableDamageWeaponBehavior.jvm_collideInterface_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        JR.send(this$damageUtil, "jm_process_2", ownerLayer, collidableInterfaceCompositeInterface)
        this$collided <- TRUE
}
JR.defineMethod(CollidableDamageWeaponBehavior.jclass, "jm_collideInterface_2", CollidableDamageWeaponBehavior.jvm_collideInterface_2)

CollidableDamageWeaponBehavior.jvm_getCollisionTypeWith_1 <- function(this, layerInterface) {
        return(JR.get(CollisionTypeFactory.jm_getInstance_0(), "COLLISION"))
}
JR.defineMethod(CollidableDamageWeaponBehavior.jclass, "jm_getCollisionTypeWith_1", CollidableDamageWeaponBehavior.jvm_getCollisionTypeWith_1)

CollidableDamageWeaponBehavior.jvm_isCollided_0 <- function(this) {
        return(this$collided)
}
JR.defineMethod(CollidableDamageWeaponBehavior.jclass, "jm_isCollided_0", CollidableDamageWeaponBehavior.jvm_isCollided_0)

CollidableDamageWeaponBehavior.jvm_setCollided_1 <- function(this, collided) {
        this$collided <- collided
}
JR.defineMethod(CollidableDamageWeaponBehavior.jclass, "jm_setCollided_1", CollidableDamageWeaponBehavior.jvm_setCollided_1)



