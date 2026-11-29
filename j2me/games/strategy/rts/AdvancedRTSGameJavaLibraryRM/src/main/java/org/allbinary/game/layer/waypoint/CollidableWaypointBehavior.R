# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.waypoint

CollidableWaypointBehavior.jclass <- JR.newClass("CollidableWaypointBehavior", function() CollidableRTSBehavior.jclass, function() list(),
    list(), FALSE)
CollidableWaypointBehavior.jclinitDone <- FALSE
CollidableWaypointBehavior.jclinit <- function() {
    if (!CollidableWaypointBehavior.jclinitDone) {
        CollidableWaypointBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableWaypointBehavior.jfields <- function(this) {
    invisible(NULL)
}

CollidableWaypointBehavior.jinit_1 <- function(this, collidable) {
        CollidableRTSBehavior.jinit_1(this, collidable)
        CollidableWaypointBehavior.jfields(this)
    invisible(this)
}
CollidableWaypointBehavior.jnew_1 <- function(jp1) { this <- JR.newObject(CollidableWaypointBehavior.jclass); CollidableWaypointBehavior.jinit_1(this, jp1); this }

CollidableWaypointBehavior.jvm_isCollision_2 <- function(this, ownerLayer, collisionLayer) {
        return(FALSE)
}
JR.defineMethod(CollidableWaypointBehavior.jclass, "jm_isCollision_2", CollidableWaypointBehavior.jvm_isCollision_2)

CollidableWaypointBehavior.jvm_collide_2 <- function(this, ownerLayer, collisionLayer) {
}
JR.defineMethod(CollidableWaypointBehavior.jclass, "jm_collide_2", CollidableWaypointBehavior.jvm_collide_2)

CollidableWaypointBehavior.jvm_isCollisionInterface_2 <- function(this, ownerLayer, collidableInterface) {
        return(FALSE)
}
JR.defineMethod(CollidableWaypointBehavior.jclass, "jm_isCollisionInterface_2", CollidableWaypointBehavior.jvm_isCollisionInterface_2)

CollidableWaypointBehavior.jvm_collideInterface_2 <- function(this, ownerLayer, collidableInterface) {
}
JR.defineMethod(CollidableWaypointBehavior.jclass, "jm_collideInterface_2", CollidableWaypointBehavior.jvm_collideInterface_2)



