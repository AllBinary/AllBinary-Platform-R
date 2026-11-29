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
# package org.allbinary.layer.relationship

MiddleRelativeLayerRelationship.jclass <- JR.newClass("MiddleRelativeLayerRelationship", function() RelativeLayerRelationship.jclass, function() list(),
    list(), FALSE)
MiddleRelativeLayerRelationship.jclinitDone <- FALSE
MiddleRelativeLayerRelationship.jclinit <- function() {
    if (!MiddleRelativeLayerRelationship.jclinitDone) {
        MiddleRelativeLayerRelationship.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MiddleRelativeLayerRelationship.jfields <- function(this) {
    invisible(NULL)
}

MiddleRelativeLayerRelationship.jinit_1 <- function(this, layer) {
        RelativeLayerRelationship.jinit_3(this, layer, JR.send(PointFactory.jm_getInstance_0(), "jm_createXY_2", JR.send(layer, "jm_getHalfWidth_0"), JR.send(layer, "jm_getHalfHeight_0")), JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
        MiddleRelativeLayerRelationship.jfields(this)
    invisible(this)
}
MiddleRelativeLayerRelationship.jnew_1 <- function(jp1) { this <- JR.newObject(MiddleRelativeLayerRelationship.jclass); MiddleRelativeLayerRelationship.jinit_1(this, jp1); this }



