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

LayerCollisionUtil.jclass <- JR.newClass("LayerCollisionUtil", function() JObject.jclass, function() list(),
    list(collisionProcessor = NULL), FALSE)
LayerCollisionUtil.jcell_instance <- NULL
LayerCollisionUtil.jclinitDone <- FALSE
LayerCollisionUtil.jclinit <- function() {
    if (!LayerCollisionUtil.jclinitDone) {
        LayerCollisionUtil.jclinitDone <<- TRUE
        LayerCollisionUtil.jcell_instance <<- LayerCollisionUtil.jnew_0()
    }
    invisible(NULL)
}
LayerCollisionUtil.jstatic_instance <- function() { LayerCollisionUtil.jclinit(); LayerCollisionUtil.jcell_instance }
LayerCollisionUtil.jsetstatic_instance <- function(jvalue) { LayerCollisionUtil.jclinit(); LayerCollisionUtil.jcell_instance <<- jvalue; invisible(jvalue) }

LayerCollisionUtil.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

LayerCollisionUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LayerCollisionUtil.jfields(this)
        features <- Features.jm_getInstance_0()
        gameFeatureFactory <- GameFeatureFactory.jm_getInstance_0()
        if (JR.send(OpenGLFeatureUtil.jm_getInstance_0(), "jm_isAnyThreed_0") && !JR.send(features, "jm_isFeature_1", JR.get(gameFeatureFactory, "COLLISIONS_FORCED_TWO_DIMENSIONAL"))) {
            this$collisionProcessor <- CollisionThreedProcessor.jnew_0()
        } else {
            this$collisionProcessor <- Collision2DProcessor.jnew_0()
        }
    invisible(this)
}
LayerCollisionUtil.jnew_0 <- function() { this <- JR.newObject(LayerCollisionUtil.jclass); LayerCollisionUtil.jinit_0(this); this }

LayerCollisionUtil.jm_getInstance_0 <- function() {
        return(LayerCollisionUtil.jstatic_instance())
}

LayerCollisionUtil.jvm_isCollision_2 <- function(this, myLayer, myLayer2) {
        return(JR.send(this$collisionProcessor, "jm_isCollision_2", myLayer, myLayer2))
}
JR.defineMethod(LayerCollisionUtil.jclass, "jm_isCollision_2", LayerCollisionUtil.jvm_isCollision_2)



