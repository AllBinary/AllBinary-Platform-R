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

Points30kPickedUpLayerInterfaceFactory.jclass <- JR.newClass("Points30kPickedUpLayerInterfaceFactory", function() PickedUpLayerInterfaceFactory.jclass, function() list(PickupProcessorInterface.jclass),
    list(pool = NULL), FALSE)
Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <- NULL
Points30kPickedUpLayerInterfaceFactory.jclinitDone <- FALSE
Points30kPickedUpLayerInterfaceFactory.jclinit <- function() {
    if (!Points30kPickedUpLayerInterfaceFactory.jclinitDone) {
        Points30kPickedUpLayerInterfaceFactory.jclinitDone <<- TRUE
        Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <<- CountedPickedUpLayerInterfaceFactory.jstatic_NULL_COUNTED_PICKUP_LAYER_FACTORY()
    }
    invisible(NULL)
}
Points30kPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface <- function() { Points30kPickedUpLayerInterfaceFactory.jclinit(); Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface }
Points30kPickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface <- function(jvalue) { Points30kPickedUpLayerInterfaceFactory.jclinit(); Points30kPickedUpLayerInterfaceFactory.jcell_pickedUpLayerInterfaceFactoryInterface <<- jvalue; invisible(jvalue) }

Points30kPickedUpLayerInterfaceFactory.jfields <- function(this) {
    this$pool <- PointsLayerCircularStaticPool.jnew_2(PointsLayerFactory.jnew_1(JR.imul(JR.send(GameConfigurationUtil.jm_getInstance_0(), "jm_getCompetitionValue_0"), 30000)), 1)
    invisible(NULL)
}

Points30kPickedUpLayerInterfaceFactory.jinit_0 <- function(this) {
        PickedUpLayerInterfaceFactory.jinit_3(this, JR.get(PickedUpLayerTypeFactory.jm_getInstance_0(), "POINTS"), IconLayerFactory.jm_getInstance_3(JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(PointsResources.jm_getInstance_0(), "RESOURCE_3")), "jm_getInstance_1", 0), 10, 10), JR.send(JR.send(FeaturedAnimationInterfaceFactoryInterfaceFactory.jm_getInstance_0(), "jm_get_1", JR.get(PointsResources.jm_getInstance_0(), "RESOURCE_3")), "jm_getInstance_1", 0))
        Points30kPickedUpLayerInterfaceFactory.jfields(this)
    invisible(this)
}
Points30kPickedUpLayerInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(Points30kPickedUpLayerInterfaceFactory.jclass); Points30kPickedUpLayerInterfaceFactory.jinit_0(this); this }

Points30kPickedUpLayerInterfaceFactory.jm_init_0 <- function() {
        Points30kPickedUpLayerInterfaceFactory.jsetstatic_pickedUpLayerInterfaceFactoryInterface(Points30kPickedUpLayerInterfaceFactory.jnew_0())
}

Points30kPickedUpLayerInterfaceFactory.jvm_getTotal_0 <- function(this) {
        return(1)
}
JR.defineMethod(Points30kPickedUpLayerInterfaceFactory.jclass, "jm_getTotal_0", Points30kPickedUpLayerInterfaceFactory.jvm_getTotal_0)

Points30kPickedUpLayerInterfaceFactory.jm_getInstance_0 <- function() {
        return(Points30kPickedUpLayerInterfaceFactory.jstatic_pickedUpLayerInterfaceFactoryInterface())
}

Points30kPickedUpLayerInterfaceFactory.jvm_process_1 <- function(this, sourceLayerInterface) {
        JR.send(this$pool, "jm_visit_1", sourceLayerInterface)
}
JR.defineMethod(Points30kPickedUpLayerInterfaceFactory.jclass, "jm_process_1", Points30kPickedUpLayerInterfaceFactory.jvm_process_1)



