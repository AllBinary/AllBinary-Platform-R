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

CollisionTypeFactory.jclass <- JR.newClass("CollisionTypeFactory", function() JObject.jclass, function() list(),
    list(NONE = NULL, DAMAGE = NULL, PICKUP = NULL, COLLISION = NULL), FALSE)
CollisionTypeFactory.jcell_SINGLETON <- NULL
CollisionTypeFactory.jclinitDone <- FALSE
CollisionTypeFactory.jclinit <- function() {
    if (!CollisionTypeFactory.jclinitDone) {
        CollisionTypeFactory.jclinitDone <<- TRUE
        CollisionTypeFactory.jcell_SINGLETON <<- CollisionTypeFactory.jnew_0()
    }
    invisible(NULL)
}
CollisionTypeFactory.jstatic_SINGLETON <- function() { CollisionTypeFactory.jclinit(); CollisionTypeFactory.jcell_SINGLETON }
CollisionTypeFactory.jsetstatic_SINGLETON <- function(jvalue) { CollisionTypeFactory.jclinit(); CollisionTypeFactory.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

CollisionTypeFactory.jfields <- function(this) {
    this$NONE <- CollisionType.jnew_1("None")
    this$DAMAGE <- CollisionType.jnew_1("Damage")
    this$PICKUP <- CollisionType.jnew_1("Pickup")
    this$COLLISION <- CollisionType.jnew_1("Collision")
    invisible(NULL)
}
CollisionTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CollisionTypeFactory.jfields(this)
    invisible(this)
}
CollisionTypeFactory.jnew_0 <- function() { this <- JR.newObject(CollisionTypeFactory.jclass); CollisionTypeFactory.jinit_0(this); this }

CollisionTypeFactory.jm_getInstance_0 <- function() {
        return(CollisionTypeFactory.jstatic_SINGLETON())
}



