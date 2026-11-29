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
# package org.allbinary.game.layer.waypoint

WaypointLayerInterface.jclass <- JR.newClass("WaypointLayerInterface", function() NULL, function() list(),
    list(), TRUE)
WaypointLayerInterface.jclinitDone <- FALSE
WaypointLayerInterface.jclinit <- function() {
    if (!WaypointLayerInterface.jclinitDone) {
        WaypointLayerInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(WaypointLayerInterface.jclass, "jm_init_2")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_getMoveOutOfBuildAreaPath_1")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_setClosestGeographicMapCellHistory_1")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_teleportTo_1")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_setLoad_1")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_getSurroundingGeographicMapCellPositionList_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_isSelected_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_shouldAddWaypointFromBuilding_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_isShowMoreCaptionStates_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_trackTo_1")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_trackToDXY_2")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_buildingChase_2")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_getTrackingEvent_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_allStop_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_isWaypointListEmptyOrOnlyTargets_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_getCurrentGeographicMapCellPosition_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_getTopLeftGeographicMapCellPosition_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_getCaptionAnimationHelper_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_getWaypointBehavior_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_getWaypointLogHelper_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_getWaypoint2LogHelper_0")
JR.declareMethod(WaypointLayerInterface.jclass, "jm_getWaypointRunnableLogHelper_0")



