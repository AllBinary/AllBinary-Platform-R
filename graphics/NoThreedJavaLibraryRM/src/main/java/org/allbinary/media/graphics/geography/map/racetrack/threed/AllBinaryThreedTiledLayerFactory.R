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
# package org.allbinary.media.graphics.geography.map.racetrack.threed

AllBinaryThreedTiledLayerFactory.jclass <- JR.newClass("AllBinaryThreedTiledLayerFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
AllBinaryThreedTiledLayerFactory.jcell_instance <- NULL
AllBinaryThreedTiledLayerFactory.jclinitDone <- FALSE
AllBinaryThreedTiledLayerFactory.jclinit <- function() {
    if (!AllBinaryThreedTiledLayerFactory.jclinitDone) {
        AllBinaryThreedTiledLayerFactory.jclinitDone <<- TRUE
        AllBinaryThreedTiledLayerFactory.jcell_instance <<- AllBinaryThreedTiledLayerFactory.jnew_0()
    }
    invisible(NULL)
}
AllBinaryThreedTiledLayerFactory.jstatic_instance <- function() { AllBinaryThreedTiledLayerFactory.jclinit(); AllBinaryThreedTiledLayerFactory.jcell_instance }
AllBinaryThreedTiledLayerFactory.jsetstatic_instance <- function(jvalue) { AllBinaryThreedTiledLayerFactory.jclinit(); AllBinaryThreedTiledLayerFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AllBinaryThreedTiledLayerFactory.jfields <- function(this) {
    invisible(NULL)
}
AllBinaryThreedTiledLayerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllBinaryThreedTiledLayerFactory.jfields(this)
    invisible(this)
}
AllBinaryThreedTiledLayerFactory.jnew_0 <- function() { this <- JR.newObject(AllBinaryThreedTiledLayerFactory.jclass); AllBinaryThreedTiledLayerFactory.jinit_0(this); this }

AllBinaryThreedTiledLayerFactory.jm_getInstance_0 <- function() {
        return(AllBinaryThreedTiledLayerFactory.jstatic_instance())
}

AllBinaryThreedTiledLayerFactory.jvm_getInstance_2 <- function(this, raceTrackInfo, raceTrackData) {
        JR.throw(Exception.jnew_1("No Threed"))
}
JR.defineMethod(AllBinaryThreedTiledLayerFactory.jclass, "jm_getInstance_2", AllBinaryThreedTiledLayerFactory.jvm_getInstance_2)



