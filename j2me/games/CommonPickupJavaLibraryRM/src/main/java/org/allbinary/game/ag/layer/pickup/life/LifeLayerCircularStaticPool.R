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
# package org.allbinary.game.ag.layer.pickup.life

LifeLayerCircularStaticPool.jclass <- JR.newClass("LifeLayerCircularStaticPool", function() AllBinaryLayerCircularPool.jclass, function() list(),
    list(), FALSE)
LifeLayerCircularStaticPool.jclinitDone <- FALSE
LifeLayerCircularStaticPool.jclinit <- function() {
    if (!LifeLayerCircularStaticPool.jclinitDone) {
        LifeLayerCircularStaticPool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LifeLayerCircularStaticPool.jfields <- function(this) {
    invisible(NULL)
}

LifeLayerCircularStaticPool.jinit_2 <- function(this, allbinaryLayerFactoryInterface, total) {
    AllBinaryLayerCircularPool.jinit_0(this)
    LifeLayerCircularStaticPool.jfields(this)
        JR.sendSuper(LifeLayerCircularStaticPool.jclass, this, "jm_initAllBinaryLayerCircularPool_2", allbinaryLayerFactoryInterface, total)
    invisible(this)
}
LifeLayerCircularStaticPool.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(LifeLayerCircularStaticPool.jclass); LifeLayerCircularStaticPool.jinit_2(this, jp1, jp2); this }

LifeLayerCircularStaticPool.jvm_visit_1 <- function(this, sourceLayerInterface) {
        lifeLayer <- JR.send(this, "jm_getNextInstance_0")
        lifeInterfaceCompositeInterface <- sourceLayerInterface
        lifeInterface <- JR.send(lifeInterfaceCompositeInterface, "jm_getLifeInterface_0")
        JR.send(lifeLayer, "jm_visit_1", lifeInterface)
}
JR.defineMethod(LifeLayerCircularStaticPool.jclass, "jm_visit_1", LifeLayerCircularStaticPool.jvm_visit_1)



