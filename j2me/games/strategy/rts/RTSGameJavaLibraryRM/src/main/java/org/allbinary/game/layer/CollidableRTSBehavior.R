# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

CollidableRTSBehavior.jclass <- JR.newClass("CollidableRTSBehavior", function() CollidableDestroyableDamageableBehavior.jclass, function() list(),
    list(), FALSE)
CollidableRTSBehavior.jclinitDone <- FALSE
CollidableRTSBehavior.jclinit <- function() {
    if (!CollidableRTSBehavior.jclinitDone) {
        CollidableRTSBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableRTSBehavior.jfields <- function(this) {
    invisible(NULL)
}

CollidableRTSBehavior.jinit_1 <- function(this, collidable) {
        CollidableDestroyableDamageableBehavior.jinit_1(this, collidable)
        CollidableRTSBehavior.jfields(this)
    invisible(this)
}
CollidableRTSBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(CollidableRTSBehavior.jclass); CollidableRTSBehavior.jinit_1(this, jp1); this }

CollidableRTSBehavior.jvm_isCollision_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        collisionTypeFactory <- CollisionTypeFactory.jm_getInstance_0()
        collisionType <- JR.send(JR.send(collidableInterfaceCompositeInterface, "jm_getCollidableInferface_0"), "jm_getCollisionTypeWith_1", ownerLayer)
        if (JR.same(collisionType, JR.get(collisionTypeFactory, "PICKUP"))) {
            invisible(NULL)
        } else if (JR.same(collisionType, JR.get(collisionTypeFactory, "COLLISION"))) {
            return(JR.sendSuper(CollidableRTSBehavior.jclass, this, "jm_isCollision_2", ownerLayer, collidableInterfaceCompositeInterface))
        } else {
            if (JR.send(collidableInterfaceCompositeInterface, "jm_getX2_0") <= JR.send(ownerLayer, "jm_getXP_0") || JR.send(collidableInterfaceCompositeInterface, "jm_getY2_0") <= JR.send(ownerLayer, "jm_getYP_0") || JR.send(collidableInterfaceCompositeInterface, "jm_getYP_0") >= JR.send(ownerLayer, "jm_getY2_0") || JR.send(collidableInterfaceCompositeInterface, "jm_getXP_0") >= JR.send(ownerLayer, "jm_getX2_0")) {
                return(FALSE)
            } else {
                return(TRUE)
            }
        }
        return(FALSE)
}
JR.defineMethod(CollidableRTSBehavior.jclass, "jm_isCollision_2", CollidableRTSBehavior.jvm_isCollision_2)

CollidableRTSBehavior.jvm_collide_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        collisionTypeFactory <- CollisionTypeFactory.jm_getInstance_0()
        collisionType <- JR.send(JR.send(collidableInterfaceCompositeInterface, "jm_getCollidableInferface_0"), "jm_getCollisionTypeWith_1", ownerLayer)
        if (JR.same(collisionType, JR.get(collisionTypeFactory, "PICKUP"))) {
            invisible(NULL)
        } else if (JR.same(collisionType, JR.get(collisionTypeFactory, "COLLISION"))) {
            JR.sendSuper(CollidableRTSBehavior.jclass, this, "jm_collide_2", ownerLayer, collidableInterfaceCompositeInterface)
        } else {
            JR.send(this, "jm_collideNone_2", ownerLayer, collidableInterfaceCompositeInterface)
        }
}
JR.defineMethod(CollidableRTSBehavior.jclass, "jm_collide_2", CollidableRTSBehavior.jvm_collide_2)

CollidableRTSBehavior.jvm_collideNone_2 <- function(this, ownerLayer, collidableInterface) {
}
JR.defineMethod(CollidableRTSBehavior.jclass, "jm_collideNone_2", CollidableRTSBehavior.jvm_collideNone_2)



