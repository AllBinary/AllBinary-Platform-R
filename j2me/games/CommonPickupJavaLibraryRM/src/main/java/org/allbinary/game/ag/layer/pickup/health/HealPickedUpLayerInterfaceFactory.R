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

HealPickedUpLayerInterfaceFactory.jclass <- JR.newClass("HealPickedUpLayerInterfaceFactory", function() PickedUpLayerInterfaceFactory.jclass, function() list(PickupProcessorInterface.jclass),
    list(pool = NULL), FALSE)
HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <- NULL
HealPickedUpLayerInterfaceFactory.jclinitDone <- FALSE
HealPickedUpLayerInterfaceFactory.jclinit <- function() {
    if (!HealPickedUpLayerInterfaceFactory.jclinitDone) {
        HealPickedUpLayerInterfaceFactory.jclinitDone <<- TRUE
        HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <<- CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY()
    }
    invisible(NULL)
}
HealPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface <- function() { HealPickedUpLayerInterfaceFactory.jclinit(); HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface }
HealPickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface <- function(jvalue) { HealPickedUpLayerInterfaceFactory.jclinit(); HealPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <<- jvalue; invisible(jvalue) }

HealPickedUpLayerInterfaceFactory.jfields <- function(this) {
    this$pool <- HealLayerCircularStaticPool.jnew_2(HealLayerFactory.jnew_0(), 1)
    invisible(NULL)
}

HealPickedUpLayerInterfaceFactory.jinit_0 <- function(this) {
        PickedUpLayerInterfaceFactory.jinit_3(this, JR.get(PickedUpLayerTypeFactory.jm_getInstance_0(), "HEAL"), IconLayerFactory.jm_getInstance_3(JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(HealthResources.jm_getInstance_0(), "RESOURCE")), "jm_getInstance_1", 0), 10, 10), JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(HealthResources.jm_getInstance_0(), "RESOURCE")), "jm_getInstance_1", 0))
        HealPickedUpLayerInterfaceFactory.jfields(this)
    invisible(this)
}
HealPickedUpLayerInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(HealPickedUpLayerInterfaceFactory.jclass); HealPickedUpLayerInterfaceFactory.jinit_0(this); this }

HealPickedUpLayerInterfaceFactory.jm_init_0 <- function() {
        HealPickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface(HealPickedUpLayerInterfaceFactory.jnew_0())
}

HealPickedUpLayerInterfaceFactory.jvm_getTotal_0 <- function(this) {
        return(1)
}
JR.defineMethod(HealPickedUpLayerInterfaceFactory.jclass, "jm_getTotal_0", HealPickedUpLayerInterfaceFactory.jvm_getTotal_0)

HealPickedUpLayerInterfaceFactory.jm_getInstance_0 <- function() {
        return(HealPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface())
}

HealPickedUpLayerInterfaceFactory.jvm_process_1 <- function(this, sourceLayerInterface) {
        JR.send(this$pool, "jm_visit_1", sourceLayerInterface)
}
JR.defineMethod(HealPickedUpLayerInterfaceFactory.jclass, "jm_process_1", HealPickedUpLayerInterfaceFactory.jvm_process_1)



