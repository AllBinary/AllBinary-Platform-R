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

CollidableCharacterNoDamageBehavior.jclass <- JR.newClass("CollidableCharacterNoDamageBehavior", function() CollidableDestroyableDamageableBehavior.jclass, function() list(),
    list(), FALSE)
CollidableCharacterNoDamageBehavior.jclinitDone <- FALSE
CollidableCharacterNoDamageBehavior.jclinit <- function() {
    if (!CollidableCharacterNoDamageBehavior.jclinitDone) {
        CollidableCharacterNoDamageBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableCharacterNoDamageBehavior.jfields <- function(this) {
    invisible(NULL)
}

CollidableCharacterNoDamageBehavior.jinit_1 <- function(this, collidable) {
        CollidableDestroyableDamageableBehavior.jinit_1(this, collidable)
        CollidableCharacterNoDamageBehavior.jfields(this)
    invisible(this)
}
CollidableCharacterNoDamageBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(CollidableCharacterNoDamageBehavior.jclass); CollidableCharacterNoDamageBehavior.jinit_1(this, jp1); this }

CollidableCharacterNoDamageBehavior.jvm_collide_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        collisionTypeFactory <- CollisionTypeFactory.jm_getInstance_0()
        collisionType <- JR.send(JR.send(collidableInterfaceCompositeInterface, "jm_getCollidableInferface_0"), "jm_getCollisionTypeWith_1", ownerLayer)
        if (JR.same(collisionType, JR.get(collisionTypeFactory, "PICKUP"))) {
            collidableDestroyableDamageableLayer <- ownerLayer
            JR.send(JR.send(collidableDestroyableDamageableLayer, "jm_getPickupBehavior_0"), "jm_doPickupLayer_1", collidableInterfaceCompositeInterface)
        } else {
            invisible(NULL)
        }
}
JR.defineMethod(CollidableCharacterNoDamageBehavior.jclass, "jm_collide_2", CollidableCharacterNoDamageBehavior.jvm_collide_2)

CollidableCharacterNoDamageBehavior.jvm_collideInterface_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        ForcedLogUtil.jm_log_2(JR.get(this$commonStrings, "NOT_IMPLEMENTED"), this)
}
JR.defineMethod(CollidableCharacterNoDamageBehavior.jclass, "jm_collideInterface_2", CollidableCharacterNoDamageBehavior.jvm_collideInterface_2)



