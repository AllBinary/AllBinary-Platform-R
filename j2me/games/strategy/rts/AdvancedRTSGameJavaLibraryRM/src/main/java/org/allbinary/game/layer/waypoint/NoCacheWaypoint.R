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
# package org.allbinary.game.layer.waypoint

NoCacheWaypoint.jclass <- JR.newClass("NoCacheWaypoint", function() WaypointBase.jclass, function() list(BuildingEventListenerInterface.jclass),
    list(ownerLayer = NULL), FALSE)
NoCacheWaypoint.jclinitDone <- FALSE
NoCacheWaypoint.jclinit <- function() {
    if (!NoCacheWaypoint.jclinitDone) {
        NoCacheWaypoint.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoCacheWaypoint.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

NoCacheWaypoint.jinit_2 <- function(this, ownerLayer, sound) {
        WaypointBase.jinit_1(this, sound)
        NoCacheWaypoint.jfields(this)
        this$ownerLayer <- ownerLayer
    invisible(this)
}
NoCacheWaypoint.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(NoCacheWaypoint.jclass); NoCacheWaypoint.jinit_2(this, jp1, jp2); this }

NoCacheWaypoint.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        JR.sendSuper(NoCacheWaypoint.jclass, this, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
}
JR.defineMethod(NoCacheWaypoint.jclass, "jm_setAllBinaryGameLayerManager_1", NoCacheWaypoint.jvm_setAllBinaryGameLayerManager_1)

NoCacheWaypoint.jvm_releaseCachedPaths_0 <- function(this) {
}
JR.defineMethod(NoCacheWaypoint.jclass, "jm_releaseCachedPaths_0", NoCacheWaypoint.jvm_releaseCachedPaths_0)

NoCacheWaypoint.jvm_getPathsListFromCacheOnly_1 <- function(this, geographicMapCellPosition) {
        return(JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
}
JR.defineMethod(NoCacheWaypoint.jclass, "jm_getPathsListFromCacheOnly_1", NoCacheWaypoint.jvm_getPathsListFromCacheOnly_1)

NoCacheWaypoint.jvm_getPathsListRunnable_1 <- function(this, geographicMapCellPosition) {
        return(JR.send(this, "jm_createPaths_1", geographicMapCellPosition))
}
JR.defineMethod(NoCacheWaypoint.jclass, "jm_getPathsListRunnable_1", NoCacheWaypoint.jvm_getPathsListRunnable_1)

NoCacheWaypoint.jvm_getEndGeographicMapCellPosition_1 <- function(this, startGeographicMapCellPosition) {
        endList <- JR.send(this$ownerLayer, "jm_getEndGeographicMapCellPositionList_0")
        endGeographicMapCellPosition <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getRandom_1", endList)
        if (JR.same(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
            {
                index <- JR.i32(JR.send(endList, "jm_size_0") - 1)
                while (index >= 0) {
                endGeographicMapCellPosition <- JR.send(endList, "jm_get_1", index)
                if (!JR.same(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
                    break
                }
                    index <- JR.i32(index - 1)
                }
            }
        }
        return(endGeographicMapCellPosition)
}
JR.defineMethod(NoCacheWaypoint.jclass, "jm_getEndGeographicMapCellPosition_1", NoCacheWaypoint.jvm_getEndGeographicMapCellPosition_1)

NoCacheWaypoint.jvm_createPaths_1 <- function(this, startGeographicMapCellPosition) {
        endGeographicMapCellPosition <- JR.send(this, "jm_getEndGeographicMapCellPosition_1", startGeographicMapCellPosition)
        if (is.null(endGeographicMapCellPosition)) {
            return(JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
        }
        if (JR.same(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
            if (JR.send(this$ownerLayer, "jm_shouldHandleStartSameAsEnd_0")) {
                return(JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
            } else {
                JR.throw(Exception.jnew_1(JR.concat("Start should not be End: ", JR.str(endGeographicMapCellPosition))))
            }
        }
        geographicMapCompositeInterface <- this$allBinaryGameLayerManagerP
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        raceTrackGeographicMap <- geographicMapInterface
        raceTrackGeographicMapCellTypeFactory <- JR.send(raceTrackGeographicMap, "jm_getGeographicMapCellTypeFactory_0")
        customMapGenerator <- JR.send(raceTrackGeographicMap, "jm_getCustomMapGenerator_0")
        JR.send(customMapGenerator, "jm_copyMapIntoCustomMap_0")
        customMapArray <- JR.send(customMapGenerator, "jm_getCustomMapArray_0")
        JR.aset(JR.aget(customMapArray, JR.send(startGeographicMapCellPosition, "jm_getRow_0")), JR.send(startGeographicMapCellPosition, "jm_getColumn_0"), JR.send(raceTrackGeographicMapCellTypeFactory, "jm_getStartType_0"))
        JR.aset(JR.aget(customMapArray, JR.send(endGeographicMapCellPosition, "jm_getRow_0")), JR.send(endGeographicMapCellPosition, "jm_getColumn_0"), JR.send(raceTrackGeographicMapCellTypeFactory, "jm_getEndType_0"))
        pathFindingInfo <- JR.send(PathFindingInfoFactory.jm_getInstance_0(), "jm_getInstancePathFindingInfo_2", raceTrackGeographicMap, customMapArray)
        list <- JR.send(PathGenerator.jm_getInstance_0(), "jm_getInstanceNoCache_3", geographicMapInterface, pathFindingInfo, 2)
        if (JR.send(list, "jm_size_0") < 1) {
            JR.throw(Exception.jnew_1("Path may have been cleared by clearing caching"))
        }
        return(list)
}
JR.defineMethod(NoCacheWaypoint.jclass, "jm_createPaths_1", NoCacheWaypoint.jvm_createPaths_1)

NoCacheWaypoint.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(NoCacheWaypoint.jclass, "jm_onEvent_1", NoCacheWaypoint.jvm_onEvent_1)

NoCacheWaypoint.jvm_onBuildingEvent_1 <- function(this, event) {
}
JR.defineMethod(NoCacheWaypoint.jclass, "jm_onBuildingEvent_1", NoCacheWaypoint.jvm_onBuildingEvent_1)

NoCacheWaypoint.jvm_reset_0 <- function(this) {
        JR.send(JR.send(this, "jm_getConnectedWaypointList_0"), "jm_clear_0")
}
JR.defineMethod(NoCacheWaypoint.jclass, "jm_reset_0", NoCacheWaypoint.jvm_reset_0)

NoCacheWaypoint.jvm_visit_1 <- function(this, unitLayer) {
        if (!JR.same(JR.aget(JR.send(unitLayer, "jm_getGroupInterface_0"), 0), JR.aget(JR.send(this$ownerLayer, "jm_getGroupInterface_0"), 0))) {
            return(invisible(NULL))
        }
        size <- JR.send(JR.send(this, "jm_getConnectedWaypointList_0"), "jm_size_0")
        if (size > 0) {
            unitWaypointBehavior <- JR.send(unitLayer, "jm_getWaypointBehavior_0")
            while (JR.send(JR.send(this, "jm_getConnectedWaypointList_0"), "jm_size_0") > 0) {
                rtsLayer <- JR.send(JR.send(this, "jm_getConnectedWaypointList_0"), "jm_get_1", 0)
                if (JR.send(rtsLayer, "jm_isDestroyed_0")) {
                    JR.send(JR.send(this, "jm_getConnectedWaypointList_0"), "jm_remove_1", rtsLayer)
                } else {
                    JR.send(unitLayer, "jm_handleCost_1", this$ownerLayer)
                    JR.send(unitWaypointBehavior, "jm_insertWaypoint_2", 0, rtsLayer)
                    break
                }
            }
        }
}
JR.defineMethod(NoCacheWaypoint.jclass, "jm_visit_1", NoCacheWaypoint.jvm_visit_1)



