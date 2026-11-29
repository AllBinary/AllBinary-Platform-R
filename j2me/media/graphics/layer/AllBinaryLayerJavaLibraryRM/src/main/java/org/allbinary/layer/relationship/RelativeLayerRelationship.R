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

RelativeLayerRelationship.jclass <- JR.newClass("RelativeLayerRelationship", function() RelativeRelationship.jclass, function() list(),
    list(layer = NULL), FALSE)
RelativeLayerRelationship.jclinitDone <- FALSE
RelativeLayerRelationship.jclinit <- function() {
    if (!RelativeLayerRelationship.jclinitDone) {
        RelativeLayerRelationship.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RelativeLayerRelationship.jfields <- function(this) {
    this$layer <- AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()
    invisible(NULL)
}

RelativeLayerRelationship.jinit_3 <- function(this, layer, point, typesAllowedList) {
        RelativeRelationship.jinit_2(this, point, typesAllowedList)
        RelativeLayerRelationship.jfields(this)
        this$layer <- layer
    invisible(this)
}
RelativeLayerRelationship.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(RelativeLayerRelationship.jclass); RelativeLayerRelationship.jinit_3(this, jp1, jp2, jp3); this }

RelativeLayerRelationship.jvm_getX_0 <- function(this) {
        return(JR.i32(JR.send(this$layer, "jm_getXP_0") + JR.sendSuper(RelativeLayerRelationship.jclass, this, "jm_getX_0")))
}
JR.defineMethod(RelativeLayerRelationship.jclass, "jm_getX_0", RelativeLayerRelationship.jvm_getX_0)

RelativeLayerRelationship.jvm_getY_0 <- function(this) {
        return(JR.i32(JR.send(this$layer, "jm_getYP_0") + JR.sendSuper(RelativeLayerRelationship.jclass, this, "jm_getY_0")))
}
JR.defineMethod(RelativeLayerRelationship.jclass, "jm_getY_0", RelativeLayerRelationship.jvm_getY_0)

RelativeLayerRelationship.jvm_getZ_0 <- function(this) {
        return(JR.i32(JR.send(this$layer, "jm_getZP_0") + JR.sendSuper(RelativeLayerRelationship.jclass, this, "jm_getZ_0")))
}
JR.defineMethod(RelativeLayerRelationship.jclass, "jm_getZ_0", RelativeLayerRelationship.jvm_getZ_0)



