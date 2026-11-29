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
# package org.allbinary.game.ag.layer.pickup.points

PointsLayerFactory.jclass <- JR.newClass("PointsLayerFactory", function() JObject.jclass, function() list(AllBinaryLayerFactoryInterface.jclass),
    list(points = 0), FALSE)
PointsLayerFactory.jclinitDone <- FALSE
PointsLayerFactory.jclinit <- function() {
    if (!PointsLayerFactory.jclinitDone) {
        PointsLayerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PointsLayerFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PointsLayerFactory.jinit_1 <- function(this, points) {
    JObject.jinit_0(this)
    PointsLayerFactory.jfields(this)
        this$points <- points
    invisible(this)
}
PointsLayerFactory.jnew_1 <- function(jp1) { this <- JR.newObject(PointsLayerFactory.jclass); PointsLayerFactory.jinit_1(this, jp1); this }

PointsLayerFactory.jvm_getInstance_0 <- function(this) {
        return(PointsLayer.jnew_1(this$points))
}
JR.defineMethod(PointsLayerFactory.jclass, "jm_getInstance_0", PointsLayerFactory.jvm_getInstance_0)



