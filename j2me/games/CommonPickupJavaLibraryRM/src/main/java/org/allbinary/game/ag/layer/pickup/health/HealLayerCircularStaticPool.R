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
# package org.allbinary.game.ag.layer.pickup.health

HealLayerCircularStaticPool.jclass <- JR.newClass("HealLayerCircularStaticPool", function() AllBinaryLayerCircularPool.jclass, function() list(),
    list(), FALSE)
HealLayerCircularStaticPool.jclinitDone <- FALSE
HealLayerCircularStaticPool.jclinit <- function() {
    if (!HealLayerCircularStaticPool.jclinitDone) {
        HealLayerCircularStaticPool.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HealLayerCircularStaticPool.jfields <- function(this) {
    invisible(NULL)
}

HealLayerCircularStaticPool.jinit_2 <- function(this, allbinaryLayerFactoryInterface, total) {
    AllBinaryLayerCircularPool.jinit_0(this)
    HealLayerCircularStaticPool.jfields(this)
        JR.sendSuper(HealLayerCircularStaticPool.jclass, this, "jm_initAllBinaryLayerCircularPool_2", allbinaryLayerFactoryInterface, total)
    invisible(this)
}
HealLayerCircularStaticPool.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(HealLayerCircularStaticPool.jclass); HealLayerCircularStaticPool.jinit_2(this, jp1, jp2); this }

HealLayerCircularStaticPool.jvm_visit_1 <- function(this, sourceLayerInterface) {
        healLayer <- JR.send(this, "jm_getNextInstance_0")
        healthInterfaceCompositeInterface <- sourceLayerInterface
        healthInterface <- JR.send(healthInterfaceCompositeInterface, "jm_getHealthInterface_0")
        JR.send(healLayer, "jm_visit_1", healthInterface)
}
JR.defineMethod(HealLayerCircularStaticPool.jclass, "jm_visit_1", HealLayerCircularStaticPool.jvm_visit_1)



