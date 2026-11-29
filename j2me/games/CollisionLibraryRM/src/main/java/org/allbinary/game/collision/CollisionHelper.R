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

CollisionHelper.jclass <- JR.newClass("CollisionHelper", function() JObject.jclass, function() list(),
    list(sourceLayerInterface = NULL), FALSE)
CollisionHelper.jclinitDone <- FALSE
CollisionHelper.jclinit <- function() {
    if (!CollisionHelper.jclinitDone) {
        CollisionHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollisionHelper.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

CollisionHelper.jinit_1 <- function(this, sourceLayerInterface) {
    JObject.jinit_0(this)
    CollisionHelper.jfields(this)
        this$sourceLayerInterface <- sourceLayerInterface
    invisible(this)
}
CollisionHelper.jnew_1 <- function(jp1) { this <- JR.newObject(CollisionHelper.jclass); CollisionHelper.jinit_1(this, jp1); this }

CollisionHelper.jvm_isCollidable_1 <- function(this, layerInterface) {
        return(TRUE)
}
JR.defineMethod(CollisionHelper.jclass, "jm_isCollidable_1", CollisionHelper.jvm_isCollidable_1)

CollisionHelper.jvm_getOwnerLayerInterface_0 <- function(this) {
        return(this$sourceLayerInterface)
}
JR.defineMethod(CollisionHelper.jclass, "jm_getOwnerLayerInterface_0", CollisionHelper.jvm_getOwnerLayerInterface_0)

CollisionHelper.jvm_setOwnerLayerInterface_1 <- function(this, sourceLayerInterface) {
        this$sourceLayerInterface <- sourceLayerInterface
}
JR.defineMethod(CollisionHelper.jclass, "jm_setOwnerLayerInterface_1", CollisionHelper.jvm_setOwnerLayerInterface_1)



