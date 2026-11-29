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

CollidableAlwaysPickupNeverCollideBehavior.jclass <- JR.newClass("CollidableAlwaysPickupNeverCollideBehavior", function() CollidableNeverCollideBehavior.jclass, function() list(),
    list(), FALSE)
CollidableAlwaysPickupNeverCollideBehavior.jclinitDone <- FALSE
CollidableAlwaysPickupNeverCollideBehavior.jclinit <- function() {
    if (!CollidableAlwaysPickupNeverCollideBehavior.jclinitDone) {
        CollidableAlwaysPickupNeverCollideBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableAlwaysPickupNeverCollideBehavior.jfields <- function(this) {
    invisible(NULL)
}

CollidableAlwaysPickupNeverCollideBehavior.jinit_0 <- function(this) {
        CollidableNeverCollideBehavior.jinit_1(this, TRUE)
        CollidableAlwaysPickupNeverCollideBehavior.jfields(this)
    invisible(this)
}
CollidableAlwaysPickupNeverCollideBehavior.jnew_0 <- function() { this <- JR.newObject(CollidableAlwaysPickupNeverCollideBehavior.jclass); CollidableAlwaysPickupNeverCollideBehavior.jinit_0(this); this }

CollidableAlwaysPickupNeverCollideBehavior.jvm_getCollisionTypeWith_1 <- function(this, layerInterface) {
        return(JR.get(CollisionTypeFactory.jm_getInstance_0(), "PICKUP"))
}
JR.defineMethod(CollidableAlwaysPickupNeverCollideBehavior.jclass, "jm_getCollisionTypeWith_1", CollidableAlwaysPickupNeverCollideBehavior.jvm_getCollisionTypeWith_1)



