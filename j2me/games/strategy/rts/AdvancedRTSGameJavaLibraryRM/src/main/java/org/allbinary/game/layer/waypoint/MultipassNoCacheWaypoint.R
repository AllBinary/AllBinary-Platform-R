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

MultipassNoCacheWaypoint.jclass <- JR.newClass("MultipassNoCacheWaypoint", function() WaypointBase.jclass, function() list(BuildingEventListenerInterface.jclass),
    list(logUtil = NULL, ownerLayer = NULL), FALSE)
MultipassNoCacheWaypoint.jclinitDone <- FALSE
MultipassNoCacheWaypoint.jclinit <- function() {
    if (!MultipassNoCacheWaypoint.jclinitDone) {
        MultipassNoCacheWaypoint.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultipassNoCacheWaypoint.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

MultipassNoCacheWaypoint.jinit_2 <- function(this, ownerLayer, sound) {
        WaypointBase.jinit_1(this, sound)
        MultipassNoCacheWaypoint.jfields(this)
        this$ownerLayer <- ownerLayer
    invisible(this)
}
MultipassNoCacheWaypoint.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(MultipassNoCacheWaypoint.jclass); MultipassNoCacheWaypoint.jinit_2(this, jp1, jp2); this }

MultipassNoCacheWaypoint.jvm_setAllBinaryGameLayerManager_1 <- function(this, allBinaryGameLayerManager) {
        JR.sendSuper(MultipassNoCacheWaypoint.jclass, this, "jm_setAllBinaryGameLayerManager_1", allBinaryGameLayerManager)
}
JR.defineMethod(MultipassNoCacheWaypoint.jclass, "jm_setAllBinaryGameLayerManager_1", MultipassNoCacheWaypoint.jvm_setAllBinaryGameLayerManager_1)

MultipassNoCacheWaypoint.jvm_releaseCachedPaths_0 <- function(this) {
}
JR.defineMethod(MultipassNoCacheWaypoint.jclass, "jm_releaseCachedPaths_0", MultipassNoCacheWaypoint.jvm_releaseCachedPaths_0)

MultipassNoCacheWaypoint.jvm_getPathFindingInfo_1 <- function(this, geographicMapCellPosition) {
        startGeographicMapCellPosition <- geographicMapCellPosition
        endGeographicMapCellPosition <- JR.send(this, "jm_getEndGeographicMapCellPosition_1", startGeographicMapCellPosition)
        if (is.null(endGeographicMapCellPosition)) {
            return(PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO())
        }
        if (JR.same(startGeographicMapCellPosition, endGeographicMapCellPosition)) {
            if (JR.send(this$ownerLayer, "jm_shouldHandleStartSameAsEnd_0")) {
                return(PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO())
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
        return(pathFindingInfo)
}
JR.defineMethod(MultipassNoCacheWaypoint.jclass, "jm_getPathFindingInfo_1", MultipassNoCacheWaypoint.jvm_getPathFindingInfo_1)

MultipassNoCacheWaypoint.jvm_getPathsList_3 <- function(this, geographicMapCellPosition, pathFindingInfo, multipassState) {
        jcaught1 <- tryCatch({
            if (is.null(pathFindingInfo)) {
                JR.send(this$logUtil, "jm_putF_3", JR.concat("pathFindingInfo: ", JR.str(pathFindingInfo)), this, "getPathsList")
                return(JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
            }
            geographicMapCompositeInterface <- this$allBinaryGameLayerManagerP
            geographicMapInterface <- JR.aget(JR.send(geographicMapCompositeInterface, "jm_getGeographicMapInterface_0"), 0)
            list <- JR.send(PathGenerator.jm_getInstance_0(), "jm_createN_4", geographicMapInterface, pathFindingInfo, 2, multipassState)
            if (!is.null(list) && !JR.same(list, JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))) {
                if (JR.send(list, "jm_size_0") < 1) {
                    JR.throw(Exception.jnew_1("Path may have been cleared by clearing caching"))
                }
                return(list)
            }
            return(JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "getPathsList", e)
            return(JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(MultipassNoCacheWaypoint.jclass, "jm_getPathsList_3", MultipassNoCacheWaypoint.jvm_getPathsList_3)

MultipassNoCacheWaypoint.jvm_getEndGeographicMapCellPosition_1 <- function(this, startGeographicMapCellPosition) {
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
JR.defineMethod(MultipassNoCacheWaypoint.jclass, "jm_getEndGeographicMapCellPosition_1", MultipassNoCacheWaypoint.jvm_getEndGeographicMapCellPosition_1)

MultipassNoCacheWaypoint.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(MultipassNoCacheWaypoint.jclass, "jm_onEvent_1", MultipassNoCacheWaypoint.jvm_onEvent_1)

MultipassNoCacheWaypoint.jvm_onBuildingEvent_1 <- function(this, event) {
}
JR.defineMethod(MultipassNoCacheWaypoint.jclass, "jm_onBuildingEvent_1", MultipassNoCacheWaypoint.jvm_onBuildingEvent_1)

MultipassNoCacheWaypoint.jvm_reset_0 <- function(this) {
        JR.send(JR.send(this, "jm_getConnectedWaypointList_0"), "jm_clear_0")
}
JR.defineMethod(MultipassNoCacheWaypoint.jclass, "jm_reset_0", MultipassNoCacheWaypoint.jvm_reset_0)

MultipassNoCacheWaypoint.jvm_visit_1 <- function(this, unitLayer) {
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
JR.defineMethod(MultipassNoCacheWaypoint.jclass, "jm_visit_1", MultipassNoCacheWaypoint.jvm_visit_1)



