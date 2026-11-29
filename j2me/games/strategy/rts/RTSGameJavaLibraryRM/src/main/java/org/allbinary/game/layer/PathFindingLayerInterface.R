# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.layer

PathFindingLayerInterface.jclass <- JR.newClass("PathFindingLayerInterface", function() NULL, function() list(WaypointLayerInterface.jclass, GameKeyEventSourceInterface.jclass, GroupInterfaceCompositeInterface.jclass, DestroyableInterface.jclass),
    list(), TRUE)
PathFindingLayerInterface.jclinitDone <- FALSE
PathFindingLayerInterface.jclinit <- function() {
    if (!PathFindingLayerInterface.jclinitDone) {
        PathFindingLayerInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(PathFindingLayerInterface.jclass, "jm_getEndGeographicMapCellPositionList_0")
JR.declareMethod(PathFindingLayerInterface.jclass, "jm_shouldHandleStartSameAsEnd_0")
JR.declareMethod(PathFindingLayerInterface.jclass, "jm_getGeographicMapCellPositionArea_0")
JR.declareMethod(PathFindingLayerInterface.jclass, "jm_getHudPaintable_0")
JR.declareMethod(PathFindingLayerInterface.jclass, "jm_handleCost_1")
JR.declareMethod(PathFindingLayerInterface.jclass, "jm_getParentLayer_0")
JR.declareMethod(PathFindingLayerInterface.jclass, "jm_getRTSLayer2LogHelper_0")
JR.declareMethod(PathFindingLayerInterface.jclass, "jm_setTarget_1")



