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

RaceTrackPickupLayerFactory.jclass <- JR.newClass("RaceTrackPickupLayerFactory", function() JObject.jclass, function() list(AllBinaryLayerFactoryInterface.jclass),
    list(), FALSE)
RaceTrackPickupLayerFactory.jclinitDone <- FALSE
RaceTrackPickupLayerFactory.jclinit <- function() {
    if (!RaceTrackPickupLayerFactory.jclinitDone) {
        RaceTrackPickupLayerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RaceTrackPickupLayerFactory.jfields <- function(this) {
    invisible(NULL)
}
RaceTrackPickupLayerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RaceTrackPickupLayerFactory.jfields(this)
    invisible(this)
}
RaceTrackPickupLayerFactory.jnew_0 <- function() { this <- JR.newObject(RaceTrackPickupLayerFactory.jclass); RaceTrackPickupLayerFactory.jinit_0(this); this }

RaceTrackPickupLayerFactory.jvm_getInstance_0 <- function(this) {
        return(RaceTrackPickupLayer.jnew_0())
}
JR.defineMethod(RaceTrackPickupLayerFactory.jclass, "jm_getInstance_0", RaceTrackPickupLayerFactory.jvm_getInstance_0)



