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

CollidableHelperFactory.jclass <- JR.newClass("CollidableHelperFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
CollidableHelperFactory.jclinitDone <- FALSE
CollidableHelperFactory.jclinit <- function() {
    if (!CollidableHelperFactory.jclinitDone) {
        CollidableHelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CollidableHelperFactory.jfields <- function(this) {
    invisible(NULL)
}
CollidableHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CollidableHelperFactory.jfields(this)
    invisible(this)
}
CollidableHelperFactory.jnew_0 <- function() { this <- JR.newObject(CollidableHelperFactory.jclass); CollidableHelperFactory.jinit_0(this); this }

CollidableHelperFactory.jm_getInstance_0 <- function() {
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(GameFeatureFactory.jm_getInstance_0(), "COLLISIONS_WITH_SOURCE"))) {
            return(CollisionHelper.jnew_1(AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()))
        } else {
            return(SourceCollisionHelper.jnew_1(AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()))
        }
}



