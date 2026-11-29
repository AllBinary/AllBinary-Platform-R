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

CollidableNeverCollideBehaviorFactory.jclass <- JR.newClass("CollidableNeverCollideBehaviorFactory", function() CollidableBaseBehaviorFactory.jclass, function() list(),
    list(instance = NULL), FALSE)
CollidableNeverCollideBehaviorFactory.jcell_instanceC <- NULL
CollidableNeverCollideBehaviorFactory.jclinitDone <- FALSE
CollidableNeverCollideBehaviorFactory.jclinit <- function() {
    if (!CollidableNeverCollideBehaviorFactory.jclinitDone) {
        CollidableNeverCollideBehaviorFactory.jclinitDone <<- TRUE
        CollidableNeverCollideBehaviorFactory.jcell_instanceC <<- CollidableNeverCollideBehaviorFactory.jnew_0()
    }
    invisible(NULL)
}
CollidableNeverCollideBehaviorFactory.jstatic_instanceC <- function() { CollidableNeverCollideBehaviorFactory.jclinit(); CollidableNeverCollideBehaviorFactory.jcell_instanceC }
CollidableNeverCollideBehaviorFactory.jsetstatic_instanceC <- function(jvalue) { CollidableNeverCollideBehaviorFactory.jclinit(); CollidableNeverCollideBehaviorFactory.jcell_instanceC <<- jvalue; invisible(jvalue) }

CollidableNeverCollideBehaviorFactory.jfields <- function(this) {
    this$instance <- CollidableNeverCollideBehavior.jnew_1(FALSE)
    invisible(NULL)
}
CollidableNeverCollideBehaviorFactory.jinit_0 <- function(this) {
    CollidableBaseBehaviorFactory.jinit_0(this)
    CollidableNeverCollideBehaviorFactory.jfields(this)
    invisible(this)
}
CollidableNeverCollideBehaviorFactory.jnew_0 <- function() { this <- JR.newObject(CollidableNeverCollideBehaviorFactory.jclass); CollidableNeverCollideBehaviorFactory.jinit_0(this); this }

CollidableNeverCollideBehaviorFactory.jm_getInstance_0 <- function() {
        return(CollidableNeverCollideBehaviorFactory.jstatic_instanceC())
}

CollidableNeverCollideBehaviorFactory.jvm_createBehavior_0 <- function(this) {
        return(this$instance)
}
JR.defineMethod(CollidableNeverCollideBehaviorFactory.jclass, "jm_createBehavior_0", CollidableNeverCollideBehaviorFactory.jvm_createBehavior_0)



