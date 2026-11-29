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
# package org.allbinary.game.layer.special

CollidableDestroyableDamageableBehavior.jclass <- JR.newClass("CollidableDestroyableDamageableBehavior", function() CollidableBaseBehavior.jclass, function() list(),
    list(damageUtil = NULL), FALSE)
CollidableDestroyableDamageableBehavior.jclinitDone <- FALSE
CollidableDestroyableDamageableBehavior.jclinit <- function() {
    if (!CollidableDestroyableDamageableBehavior.jclinitDone) {
        CollidableDestroyableDamageableBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableDestroyableDamageableBehavior.jfields <- function(this) {
    this$damageUtil <- DamageUtil.jm_getInstance_0()
    invisible(NULL)
}

CollidableDestroyableDamageableBehavior.jinit_1 <- function(this, collidable) {
        CollidableBaseBehavior.jinit_1(this, collidable)
        CollidableDestroyableDamageableBehavior.jfields(this)
    invisible(this)
}
CollidableDestroyableDamageableBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(CollidableDestroyableDamageableBehavior.jclass); CollidableDestroyableDamageableBehavior.jinit_1(this, jp1); this }

CollidableDestroyableDamageableBehavior.jvm_isCollision_2 <- function(this, ownerLayer, collisionLayer) {
        if (!JR.same(JR.aget(JR.send(ownerLayer, "jm_getGroupInterface_0"), 0), JR.aget(JR.send(collisionLayer, "jm_getGroupInterface_0"), 0))) {
            return(JR.sendSuper(CollidableDestroyableDamageableBehavior.jclass, this, "jm_isCollision_2", ownerLayer, collisionLayer))
        }
        return(FALSE)
}
JR.defineMethod(CollidableDestroyableDamageableBehavior.jclass, "jm_isCollision_2", CollidableDestroyableDamageableBehavior.jvm_isCollision_2)

CollidableDestroyableDamageableBehavior.jvm_collide_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        ownerCollidableDestroyableDamageableLayer <- ownerLayer
        collidableDestroyableDamageableLayer <- collidableInterfaceCompositeInterface
        JR.send(ownerCollidableDestroyableDamageableLayer, "jm_damage_2", JR.send(collidableDestroyableDamageableLayer, "jm_getDamage_1", 0), 0)
}
JR.defineMethod(CollidableDestroyableDamageableBehavior.jclass, "jm_collide_2", CollidableDestroyableDamageableBehavior.jvm_collide_2)

CollidableDestroyableDamageableBehavior.jvm_isCollisionInterface_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        ForcedLogUtil.jm_log_2("No Longer Used", this)
        return(FALSE)
}
JR.defineMethod(CollidableDestroyableDamageableBehavior.jclass, "jm_isCollisionInterface_2", CollidableDestroyableDamageableBehavior.jvm_isCollisionInterface_2)

CollidableDestroyableDamageableBehavior.jvm_collideInterface_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        ForcedLogUtil.jm_log_2("No Longer Used", this)
}
JR.defineMethod(CollidableDestroyableDamageableBehavior.jclass, "jm_collideInterface_2", CollidableDestroyableDamageableBehavior.jvm_collideInterface_2)



