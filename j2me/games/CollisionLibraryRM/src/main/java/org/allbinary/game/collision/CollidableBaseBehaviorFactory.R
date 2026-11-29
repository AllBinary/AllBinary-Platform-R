# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

CollidableBaseBehaviorFactory.jclass <- JR.newClass("CollidableBaseBehaviorFactory", function() JObject.jclass, function() list(CollidableBaseBehaviorFactoryInterface.jclass),
    list(), FALSE)
CollidableBaseBehaviorFactory.jclinitDone <- FALSE
CollidableBaseBehaviorFactory.jclinit <- function() {
    if (!CollidableBaseBehaviorFactory.jclinitDone) {
        CollidableBaseBehaviorFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableBaseBehaviorFactory.jfields <- function(this) {
    invisible(NULL)
}
CollidableBaseBehaviorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CollidableBaseBehaviorFactory.jfields(this)
    invisible(this)
}
CollidableBaseBehaviorFactory.jnew_0 <- function() { this <- JR.newObject(CollidableBaseBehaviorFactory.jclass); CollidableBaseBehaviorFactory.jinit_0(this); this }

CollidableBaseBehaviorFactory.jvm_createBehavior_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(CollidableBaseBehaviorFactory.jclass, "jm_createBehavior_0", CollidableBaseBehaviorFactory.jvm_createBehavior_0)



