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
# package org.allbinary.game.collision

CollidableBaseBehavior.jclass <- JR.newClass("CollidableBaseBehavior", function() JObject.jclass, function() list(CollidableInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, layerCollisionUtil = NULL, collidable = FALSE), FALSE)
CollidableBaseBehavior.jclinitDone <- FALSE
CollidableBaseBehavior.jclinit <- function() {
    if (!CollidableBaseBehavior.jclinitDone) {
        CollidableBaseBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableBaseBehavior.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$layerCollisionUtil <- LayerCollisionUtil.jm_getInstance_0()
    this$collidable <- TRUE
    invisible(NULL)
}

CollidableBaseBehavior.jinit_1 <- function(this, collidable) {
    JObject.jinit_0(this)
    CollidableBaseBehavior.jfields(this)
        this$collidable <- collidable
    invisible(this)
}
CollidableBaseBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(CollidableBaseBehavior.jclass); CollidableBaseBehavior.jinit_1(this, jp1); this }

CollidableBaseBehavior.jvm_update_0 <- function(this) {
}
JR.defineMethod(CollidableBaseBehavior.jclass, "jm_update_0", CollidableBaseBehavior.jvm_update_0)

CollidableBaseBehavior.jvm_getName_0 <- function(this) {
        return(JR.className(this))
}
JR.defineMethod(CollidableBaseBehavior.jclass, "jm_getName_0", CollidableBaseBehavior.jvm_getName_0)

CollidableBaseBehavior.jvm_setCollidable_1 <- function(this, collidable) {
        this$collidable <- collidable
}
JR.defineMethod(CollidableBaseBehavior.jclass, "jm_setCollidable_1", CollidableBaseBehavior.jvm_setCollidable_1)

CollidableBaseBehavior.jvm_isCollidable_1 <- function(this, ownerLayer) {
        return(this$collidable)
}
JR.defineMethod(CollidableBaseBehavior.jclass, "jm_isCollidable_1", CollidableBaseBehavior.jvm_isCollidable_1)

CollidableBaseBehavior.jvm_collide_2 <- function(this, ownerLayer, allbinaryCollidableLayer) {
        JR.throw(Exception.jnew_1(JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(this$commonStrings, "NOT_IMPLEMENTED")), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "COLON_SEP")), "jm_append_1", JR.className(this)))))
}
JR.defineMethod(CollidableBaseBehavior.jclass, "jm_collide_2", CollidableBaseBehavior.jvm_collide_2)

CollidableBaseBehavior.jvm_isCollision_2 <- function(this, ownerLayer, collisionLayer) {
        return(JR.send(this$layerCollisionUtil, "jm_isCollision_2", ownerLayer, collisionLayer))
}
JR.defineMethod(CollidableBaseBehavior.jclass, "jm_isCollision_2", CollidableBaseBehavior.jvm_isCollision_2)

CollidableBaseBehavior.jvm_isCollisionInterface_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        return(JR.send(this$layerCollisionUtil, "jm_isCollision_2", ownerLayer, collidableInterfaceCompositeInterface))
}
JR.defineMethod(CollidableBaseBehavior.jclass, "jm_isCollisionInterface_2", CollidableBaseBehavior.jvm_isCollisionInterface_2)

CollidableBaseBehavior.jvm_collideInterface_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(CollidableBaseBehavior.jclass, "jm_collideInterface_2", CollidableBaseBehavior.jvm_collideInterface_2)

CollidableBaseBehavior.jvm_paint_2 <- function(this, ownerLayer, graphics) {
}
JR.defineMethod(CollidableBaseBehavior.jclass, "jm_paint_2", CollidableBaseBehavior.jvm_paint_2)

CollidableBaseBehavior.jvm_getCollisionTypeWith_1 <- function(this, layerInterface) {
        return(JR.get(CollisionTypeFactory.jm_getInstance_0(), "NONE"))
}
JR.defineMethod(CollidableBaseBehavior.jclass, "jm_getCollisionTypeWith_1", CollidableBaseBehavior.jvm_getCollisionTypeWith_1)



