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

CollidableNeverCollideBehavior.jclass <- JR.newClass("CollidableNeverCollideBehavior", function() CollidableBaseBehavior.jclass, function() list(),
    list(), FALSE)
CollidableNeverCollideBehavior.jclinitDone <- FALSE
CollidableNeverCollideBehavior.jclinit <- function() {
    if (!CollidableNeverCollideBehavior.jclinitDone) {
        CollidableNeverCollideBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableNeverCollideBehavior.jfields <- function(this) {
    invisible(NULL)
}

CollidableNeverCollideBehavior.jinit_1 <- function(this, isCollidable) {
        CollidableBaseBehavior.jinit_1(this, isCollidable)
        CollidableNeverCollideBehavior.jfields(this)
    invisible(this)
}
CollidableNeverCollideBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(CollidableNeverCollideBehavior.jclass); CollidableNeverCollideBehavior.jinit_1(this, jp1); this }

CollidableNeverCollideBehavior.jvm_isCollision_2 <- function(this, ownerLayer, allbinaryCollidableLayer) {
        return(FALSE)
}
JR.defineMethod(CollidableNeverCollideBehavior.jclass, "jm_isCollision_2", CollidableNeverCollideBehavior.jvm_isCollision_2)

CollidableNeverCollideBehavior.jvm_collide_2 <- function(this, ownerLayer, allbinaryCollidableLayer) {
}
JR.defineMethod(CollidableNeverCollideBehavior.jclass, "jm_collide_2", CollidableNeverCollideBehavior.jvm_collide_2)

CollidableNeverCollideBehavior.jvm_collideInterface_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
}
JR.defineMethod(CollidableNeverCollideBehavior.jclass, "jm_collideInterface_2", CollidableNeverCollideBehavior.jvm_collideInterface_2)

CollidableNeverCollideBehavior.jvm_isCollisionInterface_2 <- function(this, ownerLayer, collidableInterfaceCompositeInterface) {
        return(FALSE)
}
JR.defineMethod(CollidableNeverCollideBehavior.jclass, "jm_isCollisionInterface_2", CollidableNeverCollideBehavior.jvm_isCollisionInterface_2)



