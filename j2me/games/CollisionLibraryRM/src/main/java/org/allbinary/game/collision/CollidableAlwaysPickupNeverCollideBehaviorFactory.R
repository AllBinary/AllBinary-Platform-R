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

CollidableAlwaysPickupNeverCollideBehaviorFactory.jclass <- JR.newClass("CollidableAlwaysPickupNeverCollideBehaviorFactory", function() CollidableBaseBehaviorFactory.jclass, function() list(),
    list(instance = NULL), FALSE)
CollidableAlwaysPickupNeverCollideBehaviorFactory.jcell_instanceC <- NULL
CollidableAlwaysPickupNeverCollideBehaviorFactory.jclinitDone <- FALSE
CollidableAlwaysPickupNeverCollideBehaviorFactory.jclinit <- function() {
    if (!CollidableAlwaysPickupNeverCollideBehaviorFactory.jclinitDone) {
        CollidableAlwaysPickupNeverCollideBehaviorFactory.jclinitDone <<- TRUE
        CollidableAlwaysPickupNeverCollideBehaviorFactory.jcell_instanceC <<- CollidableAlwaysPickupNeverCollideBehaviorFactory.jnew_0()
    }
    invisible(NULL)
}
CollidableAlwaysPickupNeverCollideBehaviorFactory.jstatic_instanceC <- function() { CollidableAlwaysPickupNeverCollideBehaviorFactory.jclinit(); CollidableAlwaysPickupNeverCollideBehaviorFactory.jcell_instanceC }
CollidableAlwaysPickupNeverCollideBehaviorFactory.jsetstatic_instanceC <- function(jvalue) { CollidableAlwaysPickupNeverCollideBehaviorFactory.jclinit(); CollidableAlwaysPickupNeverCollideBehaviorFactory.jcell_instanceC <<- jvalue; invisible(jvalue) }

CollidableAlwaysPickupNeverCollideBehaviorFactory.jfields <- function(this) {
    this$instance <- CollidableAlwaysPickupNeverCollideBehavior.jnew_0()
    invisible(NULL)
}
CollidableAlwaysPickupNeverCollideBehaviorFactory.jinit_0 <- function(this) {
    CollidableBaseBehaviorFactory.jinit_0(this)
    CollidableAlwaysPickupNeverCollideBehaviorFactory.jfields(this)
    invisible(this)
}
CollidableAlwaysPickupNeverCollideBehaviorFactory.jnew_0 <- function() { this <- JR.newObject(CollidableAlwaysPickupNeverCollideBehaviorFactory.jclass); CollidableAlwaysPickupNeverCollideBehaviorFactory.jinit_0(this); this }

CollidableAlwaysPickupNeverCollideBehaviorFactory.jm_getInstance_0 <- function() {
        return(CollidableAlwaysPickupNeverCollideBehaviorFactory.jstatic_instanceC())
}

CollidableAlwaysPickupNeverCollideBehaviorFactory.jvm_createBehavior_0 <- function(this) {
        return(this$instance)
}
JR.defineMethod(CollidableAlwaysPickupNeverCollideBehaviorFactory.jclass, "jm_createBehavior_0", CollidableAlwaysPickupNeverCollideBehaviorFactory.jvm_createBehavior_0)



