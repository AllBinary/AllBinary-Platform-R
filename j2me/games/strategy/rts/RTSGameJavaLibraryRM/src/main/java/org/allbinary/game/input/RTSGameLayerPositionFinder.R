# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input

RTSGameLayerPositionFinder.jclass <- JR.newClass("RTSGameLayerPositionFinder", function() JObject.jclass, function() list(LayerPositionFinderInterface.jclass),
    list(), FALSE)
RTSGameLayerPositionFinder.jcell_instance <- NULL
RTSGameLayerPositionFinder.jclinitDone <- FALSE
RTSGameLayerPositionFinder.jclinit <- function() {
    if (!RTSGameLayerPositionFinder.jclinitDone) {
        RTSGameLayerPositionFinder.jclinitDone <<- TRUE
        RTSGameLayerPositionFinder.jcell_instance <<- RTSGameLayerPositionFinder.jnew_0()
    }
    invisible(NULL)
}
RTSGameLayerPositionFinder.jstatic_instance <- function() { RTSGameLayerPositionFinder.jclinit(); RTSGameLayerPositionFinder.jcell_instance }
RTSGameLayerPositionFinder.jsetstatic_instance <- function(jvalue) { RTSGameLayerPositionFinder.jclinit(); RTSGameLayerPositionFinder.jcell_instance <<- jvalue; invisible(jvalue) }

RTSGameLayerPositionFinder.jfields <- function(this) {
    invisible(NULL)
}

RTSGameLayerPositionFinder.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RTSGameLayerPositionFinder.jfields(this)
    invisible(this)
}
RTSGameLayerPositionFinder.jnew_0 <- function() { this <- JR.newObject(RTSGameLayerPositionFinder.jclass); RTSGameLayerPositionFinder.jinit_0(this); this }

RTSGameLayerPositionFinder.jm_getInstance_0 <- function() {
        return(RTSGameLayerPositionFinder.jstatic_instance())
}

RTSGameLayerPositionFinder.jvm_getLayerInterface_1 <- function(this, geographicMapCellPosition) {
        return(JR.send(DropCellPositionHistory.jm_getInstance_0(), "jm_getLayerInterface_1", geographicMapCellPosition))
}
JR.defineMethod(RTSGameLayerPositionFinder.jclass, "jm_getLayerInterface_1", RTSGameLayerPositionFinder.jvm_getLayerInterface_1)



