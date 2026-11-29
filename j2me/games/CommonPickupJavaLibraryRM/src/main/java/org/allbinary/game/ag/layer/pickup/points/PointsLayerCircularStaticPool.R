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

PointsLayerCircularStaticPool.jclass <- JR.newClass("PointsLayerCircularStaticPool", function() AllBinaryLayerCircularPool.jclass, function() list(),
    list(), FALSE)
PointsLayerCircularStaticPool.jclinitDone <- FALSE
PointsLayerCircularStaticPool.jclinit <- function() {
    if (!PointsLayerCircularStaticPool.jclinitDone) {
        PointsLayerCircularStaticPool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PointsLayerCircularStaticPool.jfields <- function(this) {
    invisible(NULL)
}

PointsLayerCircularStaticPool.jinit_2 <- function(this, allbinaryLayerFactoryInterface, total) {
    AllBinaryLayerCircularPool.jinit_0(this)
    PointsLayerCircularStaticPool.jfields(this)
        JR.sendSuper(PointsLayerCircularStaticPool.jclass, this, "jm_initAllBinaryLayerCircularPool_2", allbinaryLayerFactoryInterface, total)
    invisible(this)
}
PointsLayerCircularStaticPool.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PointsLayerCircularStaticPool.jclass); PointsLayerCircularStaticPool.jinit_2(this, jp1, jp2); this }

PointsLayerCircularStaticPool.jvm_visit_1 <- function(this, sourceLayerInterface) {
        pointsLayer <- JR.send(this, "jm_getNextInstance_0")
        scoreableInterface <- sourceLayerInterface
        JR.send(pointsLayer, "jm_visit_1", scoreableInterface)
}
JR.defineMethod(PointsLayerCircularStaticPool.jclass, "jm_visit_1", PointsLayerCircularStaticPool.jvm_visit_1)



