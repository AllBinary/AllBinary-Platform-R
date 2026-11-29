# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

AdvancedRTSGameLayerPositionFinder.jclass <- JR.newClass("AdvancedRTSGameLayerPositionFinder", function() JObject.jclass, function() list(LayerPositionFinderInterface.jclass),
    list(), FALSE)
AdvancedRTSGameLayerPositionFinder.jcell_instance <- NULL
AdvancedRTSGameLayerPositionFinder.jclinitDone <- FALSE
AdvancedRTSGameLayerPositionFinder.jclinit <- function() {
    if (!AdvancedRTSGameLayerPositionFinder.jclinitDone) {
        AdvancedRTSGameLayerPositionFinder.jclinitDone <<- TRUE
        AdvancedRTSGameLayerPositionFinder.jcell_instance <<- AdvancedRTSGameLayerPositionFinder.jnew_0()
    }
    invisible(NULL)
}
AdvancedRTSGameLayerPositionFinder.jstatic_instance <- function() { AdvancedRTSGameLayerPositionFinder.jclinit(); AdvancedRTSGameLayerPositionFinder.jcell_instance }
AdvancedRTSGameLayerPositionFinder.jsetstatic_instance <- function(jvalue) { AdvancedRTSGameLayerPositionFinder.jclinit(); AdvancedRTSGameLayerPositionFinder.jcell_instance <<- jvalue; invisible(jvalue) }

AdvancedRTSGameLayerPositionFinder.jfields <- function(this) {
    invisible(NULL)
}

AdvancedRTSGameLayerPositionFinder.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdvancedRTSGameLayerPositionFinder.jfields(this)
    invisible(this)
}
AdvancedRTSGameLayerPositionFinder.jnew_0 <- function() { this <- JR.newObject(AdvancedRTSGameLayerPositionFinder.jclass); AdvancedRTSGameLayerPositionFinder.jinit_0(this); this }

AdvancedRTSGameLayerPositionFinder.jm_getInstance_0 <- function() {
        return(AdvancedRTSGameLayerPositionFinder.jstatic_instance())
}

AdvancedRTSGameLayerPositionFinder.jvm_getLayerInterface_1 <- function(this, geographicMapCellPosition) {
        layerInterface <- JR.send(DropCellPositionHistory.jm_getInstance_0(), "jm_getLayerInterface_1", geographicMapCellPosition)
        if (JR.same(layerInterface, AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER())) {
            layerInterface <- JR.send(WaypointCellPositionHistory.jm_getInstance_0(), "jm_getLayerInterface_1", geographicMapCellPosition)
        }
        return(layerInterface)
}
JR.defineMethod(AdvancedRTSGameLayerPositionFinder.jclass, "jm_getLayerInterface_1", AdvancedRTSGameLayerPositionFinder.jvm_getLayerInterface_1)



