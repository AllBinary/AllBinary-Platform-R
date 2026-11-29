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

LifePickedUpLayerInterfaceFactory.jclass <- JR.newClass("LifePickedUpLayerInterfaceFactory", function() PickedUpLayerInterfaceFactory.jclass, function() list(PickupProcessorInterface.jclass),
    list(pool = NULL), FALSE)
LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <- NULL
LifePickedUpLayerInterfaceFactory.jclinitDone <- FALSE
LifePickedUpLayerInterfaceFactory.jclinit <- function() {
    if (!LifePickedUpLayerInterfaceFactory.jclinitDone) {
        LifePickedUpLayerInterfaceFactory.jclinitDone <<- TRUE
        LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <<- CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY()
    }
    invisible(NULL)
}
LifePickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface <- function() { LifePickedUpLayerInterfaceFactory.jclinit(); LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface }
LifePickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface <- function(jvalue) { LifePickedUpLayerInterfaceFactory.jclinit(); LifePickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <<- jvalue; invisible(jvalue) }

LifePickedUpLayerInterfaceFactory.jfields <- function(this) {
    this$pool <- LifeLayerCircularStaticPool.jnew_2(LifeLayerFactory.jnew_0(), 1)
    invisible(NULL)
}

LifePickedUpLayerInterfaceFactory.jinit_0 <- function(this) {
        PickedUpLayerInterfaceFactory.jinit_3(this, JR.get(PickedUpLayerTypeFactory.jm_getInstance_0(), "LIFE"), IconLayerFactory.jm_getInstance_3(JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(LifeResources.jm_getInstance_0(), "RESOURCE")), "jm_getInstance_1", 0), 10, 10), JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(LifeResources.jm_getInstance_0(), "RESOURCE")), "jm_getInstance_1", 0))
        LifePickedUpLayerInterfaceFactory.jfields(this)
    invisible(this)
}
LifePickedUpLayerInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(LifePickedUpLayerInterfaceFactory.jclass); LifePickedUpLayerInterfaceFactory.jinit_0(this); this }

LifePickedUpLayerInterfaceFactory.jm_init_0 <- function() {
        LifePickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface(LifePickedUpLayerInterfaceFactory.jnew_0())
}

LifePickedUpLayerInterfaceFactory.jvm_getTotal_0 <- function(this) {
        return(1)
}
JR.defineMethod(LifePickedUpLayerInterfaceFactory.jclass, "jm_getTotal_0", LifePickedUpLayerInterfaceFactory.jvm_getTotal_0)

LifePickedUpLayerInterfaceFactory.jm_getInstance_0 <- function() {
        return(LifePickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface())
}

LifePickedUpLayerInterfaceFactory.jvm_process_1 <- function(this, sourceLayerInterface) {
        JR.send(this$pool, "jm_visit_1", sourceLayerInterface)
}
JR.defineMethod(LifePickedUpLayerInterfaceFactory.jclass, "jm_process_1", LifePickedUpLayerInterfaceFactory.jvm_process_1)



