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
# package org.allbinary.media.graphics.geography.map.racetrack.drop

RaceTrackAdjacentDropLayerFactory.jclass <- JR.newClass("RaceTrackAdjacentDropLayerFactory", function() JObject.jclass, function() list(),
    list(list = NULL, basicArrayListUtil = NULL), FALSE)
RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY <- NULL
RaceTrackAdjacentDropLayerFactory.jclinitDone <- FALSE
RaceTrackAdjacentDropLayerFactory.jclinit <- function() {
    if (!RaceTrackAdjacentDropLayerFactory.jclinitDone) {
        RaceTrackAdjacentDropLayerFactory.jclinitDone <<- TRUE
        RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY <<- RaceTrackAdjacentDropLayerFactory.jnew_0()
    }
    invisible(NULL)
}
RaceTrackAdjacentDropLayerFactory.jstatic_DROP_LAYER_FACTORY <- function() { RaceTrackAdjacentDropLayerFactory.jclinit(); RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY }
RaceTrackAdjacentDropLayerFactory.jsetstatic_DROP_LAYER_FACTORY <- function(jvalue) { RaceTrackAdjacentDropLayerFactory.jclinit(); RaceTrackAdjacentDropLayerFactory.jcell_DROP_LAYER_FACTORY <<- jvalue; invisible(jvalue) }

RaceTrackAdjacentDropLayerFactory.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    invisible(NULL)
}

RaceTrackAdjacentDropLayerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RaceTrackAdjacentDropLayerFactory.jfields(this)
    invisible(this)
}
RaceTrackAdjacentDropLayerFactory.jnew_0 <- function() { this <- JR.newObject(RaceTrackAdjacentDropLayerFactory.jclass); RaceTrackAdjacentDropLayerFactory.jinit_0(this); this }

RaceTrackAdjacentDropLayerFactory.jvm_clear_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
}
JR.defineMethod(RaceTrackAdjacentDropLayerFactory.jclass, "jm_clear_0", RaceTrackAdjacentDropLayerFactory.jvm_clear_0)

RaceTrackAdjacentDropLayerFactory.jm_getInstance_0 <- function() {
        return(RaceTrackAdjacentDropLayerFactory.jstatic_DROP_LAYER_FACTORY())
}

RaceTrackAdjacentDropLayerFactory.jvm_getSize_0 <- function(this) {
        return(JR.send(this$list, "jm_size_0"))
}
JR.defineMethod(RaceTrackAdjacentDropLayerFactory.jclass, "jm_getSize_0", RaceTrackAdjacentDropLayerFactory.jvm_getSize_0)

RaceTrackAdjacentDropLayerFactory.jvm_getRandomInstance_0 <- function(this) {
        return(JR.send(this$basicArrayListUtil, "jm_getRandom_1", this$list))
}
JR.defineMethod(RaceTrackAdjacentDropLayerFactory.jclass, "jm_getRandomInstance_0", RaceTrackAdjacentDropLayerFactory.jvm_getRandomInstance_0)

RaceTrackAdjacentDropLayerFactory.jvm_add_1 <- function(this, layerInterfaceFactoryInterface) {
        JR.send(this$list, "jm_add_1", layerInterfaceFactoryInterface)
}
JR.defineMethod(RaceTrackAdjacentDropLayerFactory.jclass, "jm_add_1", RaceTrackAdjacentDropLayerFactory.jvm_add_1)



