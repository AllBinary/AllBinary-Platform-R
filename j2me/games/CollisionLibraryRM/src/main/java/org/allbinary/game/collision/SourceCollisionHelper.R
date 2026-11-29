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

SourceCollisionHelper.jclass <- JR.newClass("SourceCollisionHelper", function() CollisionHelper.jclass, function() list(),
    list(), FALSE)
SourceCollisionHelper.jclinitDone <- FALSE
SourceCollisionHelper.jclinit <- function() {
    if (!SourceCollisionHelper.jclinitDone) {
        SourceCollisionHelper.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SourceCollisionHelper.jfields <- function(this) {
    invisible(NULL)
}

SourceCollisionHelper.jinit_1 <- function(this, layerInterface) {
        CollisionHelper.jinit_1(this, layerInterface)
        SourceCollisionHelper.jfields(this)
    invisible(this)
}
SourceCollisionHelper.jnew_1 <- function(jp1) { this <- JR.newObject(SourceCollisionHelper.jclass); SourceCollisionHelper.jinit_1(this, jp1); this }

SourceCollisionHelper.jvm_isCollidable_1 <- function(this, layerInterface) {
        if (!JR.same(this$sourceLayerInterface, layerInterface)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(SourceCollisionHelper.jclass, "jm_isCollidable_1", SourceCollisionHelper.jvm_isCollidable_1)



