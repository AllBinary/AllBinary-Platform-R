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

Points20kPickedUpLayerInterfaceFactory.jclass <- JR.newClass("Points20kPickedUpLayerInterfaceFactory", function() PickedUpLayerInterfaceFactory.jclass, function() list(PickupProcessorInterface.jclass),
    list(pool = NULL), FALSE)
Points20kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <- NULL
Points20kPickedUpLayerInterfaceFactory.jclinitDone <- FALSE
Points20kPickedUpLayerInterfaceFactory.jclinit <- function() {
    if (!Points20kPickedUpLayerInterfaceFactory.jclinitDone) {
        Points20kPickedUpLayerInterfaceFactory.jclinitDone <<- TRUE
        Points20kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <<- CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY()
    }
    invisible(NULL)
}
Points20kPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface <- function() { Points20kPickedUpLayerInterfaceFactory.jclinit(); Points20kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface }
Points20kPickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface <- function(jvalue) { Points20kPickedUpLayerInterfaceFactory.jclinit(); Points20kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <<- jvalue; invisible(jvalue) }

Points20kPickedUpLayerInterfaceFactory.jfields <- function(this) {
    this$pool <- PointsLayerCircularStaticPool.jnew_2(PointsLayerFactory.jnew_1(JR.imul(JR.send(GameConfigurationUtil.jm_getInstance_0(), "jm_getCompetitionValue_0"), 20000)), 1)
    invisible(NULL)
}

Points20kPickedUpLayerInterfaceFactory.jinit_0 <- function(this) {
        PickedUpLayerInterfaceFactory.jinit_3(this, JR.get(PickedUpLayerTypeFactory.jm_getInstance_0(), "POINTS"), IconLayerFactory.jm_getInstance_3(JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(PointsResources.jm_getInstance_0(), "RESOURCE_2")), "jm_getInstance_1", 0), 10, 10), JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(PointsResources.jm_getInstance_0(), "RESOURCE_2")), "jm_getInstance_1", 0))
        Points20kPickedUpLayerInterfaceFactory.jfields(this)
    invisible(this)
}
Points20kPickedUpLayerInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(Points20kPickedUpLayerInterfaceFactory.jclass); Points20kPickedUpLayerInterfaceFactory.jinit_0(this); this }

Points20kPickedUpLayerInterfaceFactory.jm_init_0 <- function() {
        Points20kPickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface(Points20kPickedUpLayerInterfaceFactory.jnew_0())
}

Points20kPickedUpLayerInterfaceFactory.jvm_getTotal_0 <- function(this) {
        return(1)
}
JR.defineMethod(Points20kPickedUpLayerInterfaceFactory.jclass, "jm_getTotal_0", Points20kPickedUpLayerInterfaceFactory.jvm_getTotal_0)

Points20kPickedUpLayerInterfaceFactory.jm_getInstance_0 <- function() {
        return(Points20kPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface())
}

Points20kPickedUpLayerInterfaceFactory.jvm_process_1 <- function(this, sourceLayerInterface) {
        JR.send(this$pool, "jm_visit_1", sourceLayerInterface)
}
JR.defineMethod(Points20kPickedUpLayerInterfaceFactory.jclass, "jm_process_1", Points20kPickedUpLayerInterfaceFactory.jvm_process_1)



