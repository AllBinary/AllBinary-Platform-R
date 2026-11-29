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
# package org.allbinary.game.layer

LayerPlacementType.jclass <- JR.newClass("LayerPlacementType", function() JObject.jclass, function() list(),
    list(type = 0), FALSE)
LayerPlacementType.jclinitDone <- FALSE
LayerPlacementType.jclinit <- function() {
    if (!LayerPlacementType.jclinitDone) {
        LayerPlacementType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LayerPlacementType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

LayerPlacementType.jinit_1 <- function(this, type) {
    JObject.jinit_0(this)
    LayerPlacementType.jfields(this)
        this$type <- type
    invisible(this)
}
LayerPlacementType.jnew_1 <- function(jp1) { this <- JR.newObject(LayerPlacementType.jclass); LayerPlacementType.jinit_1(this, jp1); this }

LayerPlacementType.jvm_getType_0 <- function(this) {
        return(this$type)
}
JR.defineMethod(LayerPlacementType.jclass, "jm_getType_0", LayerPlacementType.jvm_getType_0)

LayerPlacementType.jvm_setType_1 <- function(this, type) {
        this$type <- type
}
JR.defineMethod(LayerPlacementType.jclass, "jm_setType_1", LayerPlacementType.jvm_setType_1)



