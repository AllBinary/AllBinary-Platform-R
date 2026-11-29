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
# package org.allbinary.game.layer.pickup

PickupLayerCircularStaticPool.jclass <- JR.newClass("PickupLayerCircularStaticPool", function() AllBinaryLayerCircularPool.jclass, function() list(),
    list(), FALSE)
PickupLayerCircularStaticPool.jcell_SINGLETON <- NULL
PickupLayerCircularStaticPool.jclinitDone <- FALSE
PickupLayerCircularStaticPool.jclinit <- function() {
    if (!PickupLayerCircularStaticPool.jclinitDone) {
        PickupLayerCircularStaticPool.jclinitDone <<- TRUE
        PickupLayerCircularStaticPool.jcell_SINGLETON <<- PickupLayerCircularStaticPool.jnew_0()
    }
    invisible(NULL)
}
PickupLayerCircularStaticPool.jstatic_SINGLETON <- function() { PickupLayerCircularStaticPool.jclinit(); PickupLayerCircularStaticPool.jcell_SINGLETON }
PickupLayerCircularStaticPool.jsetstatic_SINGLETON <- function(jvalue) { PickupLayerCircularStaticPool.jclinit(); PickupLayerCircularStaticPool.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

PickupLayerCircularStaticPool.jfields <- function(this) {
    invisible(NULL)
}

PickupLayerCircularStaticPool.jinit_0 <- function(this) {
    AllBinaryLayerCircularPool.jinit_0(this)
    PickupLayerCircularStaticPool.jfields(this)
    invisible(this)
}
PickupLayerCircularStaticPool.jnew_0 <- function() { this <- JR.newObject(PickupLayerCircularStaticPool.jclass); PickupLayerCircularStaticPool.jinit_0(this); this }

PickupLayerCircularStaticPool.jm_getInstance_0 <- function() {
        return(PickupLayerCircularStaticPool.jstatic_SINGLETON())
}

PickupLayerCircularStaticPool.jvm_getInstanceXYZ_4 <- function(this, pickedUpLayerInterfaceFactoryInterface, x, y, z) {
        pickupLayer <- JR.send(this, "jm_getNextInstance_0")
        JR.send(pickupLayer, "jm_initXYZ_3", x, y, z)
        JR.send(pickupLayer, "jm_init_2", pickedUpLayerInterfaceFactoryInterface, JR.send(pickedUpLayerInterfaceFactoryInterface, "jm_getAnimationInterface_0"))
        return(pickupLayer)
}
JR.defineMethod(PickupLayerCircularStaticPool.jclass, "jm_getInstanceXYZ_4", PickupLayerCircularStaticPool.jvm_getInstanceXYZ_4)



