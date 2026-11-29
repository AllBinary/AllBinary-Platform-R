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
# package org.allbinary.game.input.form

NullRTSGameLayerPositionFinder.jclass <- JR.newClass("NullRTSGameLayerPositionFinder", function() JObject.jclass, function() list(LayerPositionFinderInterface.jclass),
    list(), FALSE)
NullRTSGameLayerPositionFinder.jcell_instance <- NULL
NullRTSGameLayerPositionFinder.jclinitDone <- FALSE
NullRTSGameLayerPositionFinder.jclinit <- function() {
    if (!NullRTSGameLayerPositionFinder.jclinitDone) {
        NullRTSGameLayerPositionFinder.jclinitDone <<- TRUE
        NullRTSGameLayerPositionFinder.jcell_instance <<- NullRTSGameLayerPositionFinder.jnew_0()
    }
    invisible(NULL)
}
NullRTSGameLayerPositionFinder.jstatic_instance <- function() { NullRTSGameLayerPositionFinder.jclinit(); NullRTSGameLayerPositionFinder.jcell_instance }
NullRTSGameLayerPositionFinder.jsetstatic_instance <- function(jvalue) { NullRTSGameLayerPositionFinder.jclinit(); NullRTSGameLayerPositionFinder.jcell_instance <<- jvalue; invisible(jvalue) }

NullRTSGameLayerPositionFinder.jfields <- function(this) {
    invisible(NULL)
}

NullRTSGameLayerPositionFinder.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullRTSGameLayerPositionFinder.jfields(this)
    invisible(this)
}
NullRTSGameLayerPositionFinder.jnew_0 <- function() { this <- JR.newObject(NullRTSGameLayerPositionFinder.jclass); NullRTSGameLayerPositionFinder.jinit_0(this); this }

NullRTSGameLayerPositionFinder.jm_getInstance_0 <- function() {
        return(NullRTSGameLayerPositionFinder.jstatic_instance())
}

NullRTSGameLayerPositionFinder.jvm_getLayerInterface_1 <- function(this, geographicMapCellPosition) {
        layerInterface <- JR.send(DropCellPositionHistory.jm_getInstance_0(), "jm_getLayerInterface_1", geographicMapCellPosition)
        return(layerInterface)
}
JR.defineMethod(NullRTSGameLayerPositionFinder.jclass, "jm_getLayerInterface_1", NullRTSGameLayerPositionFinder.jvm_getLayerInterface_1)



