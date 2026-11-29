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

Waypoint.jclass <- JR.newClass("Waypoint", function() WaypointBase.jclass, function() list(BuildingEventListenerInterface.jclass),
    list(logUtil = NULL, basicArrayListUtil = NULL, ownerLayer = NULL, endList = NULL, paths = NULL), FALSE)
Waypoint.jclinitDone <- FALSE
Waypoint.jclinit <- function() {
    if (!Waypoint.jclinitDone) {
        Waypoint.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Waypoint.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    invisible(NULL)
    this$endList <- JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0")
    this$paths <- JR.get(this$basicArrayListUtil, "NULL_ARRAY_OF_ARRAY")
    invisible(NULL)
}

Waypoint.jinit_2 <- function(this, ownerLayer, sound) {
        WaypointBase.jinit_1(this, sound)
        Waypoint.jfields(this)
        this$ownerLayer <- ownerLayer
    invisible(this)
}
Waypoint.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(Waypoint.jclass); Waypoint.jinit_2(this, jp1, jp2); this }

Waypoint.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        JR.sendSuper(Waypoint.jclass, this, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
        geographicMapCompositeInterface <- allBinaryGameLayerManager
        geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
        tiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        if (!JR.same(this$paths, JR.get(this$basicArrayListUtil, "NULL_ARRAY_OF_ARRAY"))) {
            JR.throw(RuntimeException.jnew_0())
        }
        this$endList <- JR.send(this$ownerLayer, "jm_getEndGeographicMapCellPositionList_0")
        this$paths <- JR.newArray(NULL, JR.send(tiledLayer, "jm_getColumns_0"), JR.send(tiledLayer, "jm_getRows_0"))
        JR.send(this, "jm_clearPaths_0")
}
JR.defineMethod(Waypoint.jclass, "jm_setAllBinaryGameLayerManager_1", Waypoint.jvm_setAllBinaryGameLayerManager_1)

Waypoint.jvm_releaseCachedPaths_0 <- function(this) {
        {
            columnIndex <- JR.alength(this$paths)
            while ({ jvalue <- JR.i32(columnIndex - 1); columnIndex <- jvalue; jvalue } >= 0) {
            {
                rowIndex <- JR.alength(this$paths)
                while ({ jvalue <- JR.i32(rowIndex - 1); rowIndex <- jvalue; jvalue } >= 0) {
                pathsList <- JR.aget(JR.aget(this$paths, columnIndex), rowIndex)
                if (!JR.same(pathsList, JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))) {
                    JR.send(BasicGeographicMapExtractedPathsCacheFactory.jm_getInstance_0(), "jm_release_1", pathsList)
                }
                }
            }
            }
        }
}
JR.defineMethod(Waypoint.jclass, "jm_releaseCachedPaths_0", Waypoint.jvm_releaseCachedPaths_0)

Waypoint.jvm_getPathsListFromCacheOnly_1 <- function(this, geographicMapCellPosition) {
        return(JR.aget(JR.aget(this$paths, JR.send(geographicMapCellPosition, "jm_getColumn_0")), JR.send(geographicMapCellPosition, "jm_getRow_0")))
}
JR.defineMethod(Waypoint.jclass, "jm_getPathsListFromCacheOnly_1", Waypoint.jvm_getPathsListFromCacheOnly_1)

Waypoint.jvm_getPathsListRunnable_1 <- function(this, geographicMapCellPosition) {
        pathsList <- JR.aget(JR.aget(this$paths, JR.send(geographicMapCellPosition, "jm_getColumn_0")), JR.send(geographicMapCellPosition, "jm_getRow_0"))
        if (JR.same(pathsList, JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))) {
            pathsList <- JR.send(this, "jm_createPaths_1", geographicMapCellPosition)
            JR.aset(JR.aget(this$paths, JR.send(geographicMapCellPosition, "jm_getColumn_0")), JR.send(geographicMapCellPosition, "jm_getRow_0"), pathsList)
        }
        return(pathsList)
}
JR.defineMethod(Waypoint.jclass, "jm_getPathsListRunnable_1", Waypoint.jvm_getPathsListRunnable_1)

Waypoint.jvm_getEndGeographicMapCellPosition_1 <- function(this, startGeographicMapCellPosition) {
        endGeographicMapCellPosition <- JR.send(this$basicArrayListUtil, "jm_getRandom_1", this$endList)
        if (JR.same(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
            {
                index <- JR.i32(JR.send(this$endList, "jm_size_0") - 1)
                while (index >= 0) {
                endGeographicMapCellPosition <- JR.send(this$endList, "jm_get_1", index)
                if (!JR.same(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
                    break
                }
                    index <- JR.i32(index - 1)
                }
            }
        }
        return(endGeographicMapCellPosition)
}
JR.defineMethod(Waypoint.jclass, "jm_getEndGeographicMapCellPosition_1", Waypoint.jvm_getEndGeographicMapCellPosition_1)

Waypoint.jvm_createPaths_1 <- function(this, startGeographicMapCellPosition) {
        if (JR.send(this$endList, "jm_size_0") == 0) {
            return(JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))
        }
        endGeographicMapCellPosition <- JR.send(this, "jm_getEndGeographicMapCellPosition_1", startGeographicMapCellPosition)
        if (is.null(endGeographicMapCellPosition)) {
            return(JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))
        }
        if (JR.same(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
            if (JR.send(this$ownerLayer, "jm_shouldHandleStartSameAsEnd_0")) {
                return(JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))
            } else {
                JR.throw(Exception.jnew_1(JR.concat("Start should not be End: ", JR.str(JR.send(this$endList, "jm_size_0")))))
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
JR.defineMethod(Waypoint.jclass, "jm_createPaths_1", Waypoint.jvm_createPaths_1)

Waypoint.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(Waypoint.jclass, "jm_onEvent_1", Waypoint.jvm_onEvent_1)

Waypoint.jvm_onBuildingEvent_1 <- function(this, event) {
        JR.send(this, "jm_clearPaths_0")
}
JR.defineMethod(Waypoint.jclass, "jm_onBuildingEvent_1", Waypoint.jvm_onBuildingEvent_1)

Waypoint.jvm_clearPaths_0 <- function(this) {
        {
            columnIndex <- JR.alength(this$paths)
            while ({ jvalue <- JR.i32(columnIndex - 1); columnIndex <- jvalue; jvalue } >= 0) {
            {
                rowIndex <- JR.alength(this$paths)
                while ({ jvalue <- JR.i32(rowIndex - 1); rowIndex <- jvalue; jvalue } >= 0) {
                JR.aset(JR.aget(this$paths, columnIndex), rowIndex, JR.send(this$basicArrayListUtil, "jm_getImmutableInstance_0"))
                }
            }
            }
        }
}
JR.defineMethod(Waypoint.jclass, "jm_clearPaths_0", Waypoint.jvm_clearPaths_0)

Waypoint.jvm_reset_0 <- function(this) {
        JR.send(JR.send(this, "jm_getConnectedWaypointList_0"), "jm_clear_0")
        JR.send(this, "jm_releaseCachedPaths_0")
}
JR.defineMethod(Waypoint.jclass, "jm_reset_0", Waypoint.jvm_reset_0)

Waypoint.jvm_visit_1 <- function(this, unitLayer) {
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
JR.defineMethod(Waypoint.jclass, "jm_visit_1", Waypoint.jvm_visit_1)



