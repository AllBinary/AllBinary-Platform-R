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
# package org.allbinary.media.graphics.geography.map.racetrack

BasePathFindingInfoFactory.jclass <- JR.newClass("BasePathFindingInfoFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
BasePathFindingInfoFactory.jclinitDone <- FALSE
BasePathFindingInfoFactory.jclinit <- function() {
    if (!BasePathFindingInfoFactory.jclinitDone) {
        BasePathFindingInfoFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasePathFindingInfoFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
BasePathFindingInfoFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasePathFindingInfoFactory.jfields(this)
    invisible(this)
}
BasePathFindingInfoFactory.jnew_0 <- function() { this <- JR.newObject(BasePathFindingInfoFactory.jclass); BasePathFindingInfoFactory.jinit_0(this); this }

BasePathFindingInfoFactory.jvm_init_3 <- function(this, geographicMapInterface, pathFindingInfo, mapArray) {
        invisible(NULL)
        JR.send(JR.send(geographicMapInterface, "jm_getGeographicMapCellPositionFactory_0"), "jm_visit_1", BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jnew_4(this, geographicMapInterface, pathFindingInfo, mapArray))
}
JR.defineMethod(BasePathFindingInfoFactory.jclass, "jm_init_3", BasePathFindingInfoFactory.jvm_init_3)

BasePathFindingInfoFactory.jvm_addStartPathFindingNode_2 <- function(this, pathFindingInfo, startGeographicMapCellPosition) {
        JR.send(pathFindingInfo, "jm_addStartPathFindingNode_1", PathFindingNode.jnew_2(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"), startGeographicMapCellPosition))
}
JR.defineMethod(BasePathFindingInfoFactory.jclass, "jm_addStartPathFindingNode_2", BasePathFindingInfoFactory.jvm_addStartPathFindingNode_2)

BasePathFindingInfoFactory.jvm_addEndPathFindingNode_2 <- function(this, pathFindingInfo, endGeographicMapCellPosition) {
        JR.send(pathFindingInfo, "jm_addEndPathFindingNode_1", PathFindingNode.jnew_2(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"), endGeographicMapCellPosition))
}
JR.defineMethod(BasePathFindingInfoFactory.jclass, "jm_addEndPathFindingNode_2", BasePathFindingInfoFactory.jvm_addEndPathFindingNode_2)

BasePathFindingInfoFactory.jvm_getInstancePathFindingInfo_2 <- function(this, geographicMapInterface, graphArray) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(BasePathFindingInfoFactory.jclass, "jm_getInstancePathFindingInfo_2", BasePathFindingInfoFactory.jvm_getInstancePathFindingInfo_2)

BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jclass <- JR.newClass("BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor", function() JObject.jclass, function() list(GeographicMapCellPositionFactoryInitVisitorInterface.jclass),
    list(startLineId = 0, finishLineId = 0, pathFindingInfoFactory = NULL, geographicMapInterface = NULL, pathFindingInfo = NULL, mapArray = NULL), FALSE)
BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jclinitDone <- FALSE
BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jclinit <- function() {
    if (!BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jclinitDone) {
        BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jinit_4 <- function(this, pathFindingInfoFactory, geographicMapInterface, pathFindingInfo, mapArray) {
            JObject.jinit_0(this)
            BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jfields(this)
                this$pathFindingInfoFactory <- pathFindingInfoFactory
                this$geographicMapInterface <- geographicMapInterface
                this$pathFindingInfo <- pathFindingInfo
                this$mapArray <- mapArray
                raceTrackGeographicMapCellTypeFactory <- JR.send(geographicMapInterface, "jm_getGeographicMapCellTypeFactory_0")
                this$startLineId <- JR.send(raceTrackGeographicMapCellTypeFactory, "jm_getStartType_0")
                this$finishLineId <- JR.send(raceTrackGeographicMapCellTypeFactory, "jm_getEndType_0")
            invisible(this)
}
BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jclass); BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jinit_4(this, jp1, jp2, jp3, jp4); this }

BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jvm_visit_2 <- function(this, tiledLayer, cellPosition) {
                row <- JR.send(cellPosition, "jm_getRow_0")
                column <- JR.send(cellPosition, "jm_getColumn_0")
                jcaught1 <- tryCatch({
                    cellTypeId <- JR.aget(JR.aget(this$mapArray, row), column)
                    geographicCellType <- JR.send(this$geographicMapInterface, "jm_getCellTypeFromMapCellTypeInt_1", cellTypeId)
                    if (geographicCellType == this$startLineId) {
                        JR.send(this$pathFindingInfoFactory, "jm_addStartPathFindingNode_2", this$pathFindingInfo, cellPosition)
                    }
                    if (geographicCellType == this$finishLineId) {
                        if (geographicCellType == this$startLineId) {
                            JR.send(this$pathFindingInfoFactory, "jm_addEndPathFindingNode_2", this$pathFindingInfo, JR.send(JR.send(this$geographicMapInterface, "jm_getGeographicMapCellPositionFactoryInterface_0"), "jm_getInstance_7", this$geographicMapInterface, JR.send(cellPosition, "jm_getColumn_0"), JR.send(cellPosition, "jm_getRow_0"), JR.send(tiledLayer, "jm_getColumns_0"), JR.send(tiledLayer, "jm_getRows_0"), JR.send(tiledLayer, "jm_getCellWidth_0"), JR.send(tiledLayer, "jm_getCellHeight_0")))
                        } else {
                            JR.send(this$pathFindingInfoFactory, "jm_addEndPathFindingNode_2", this$pathFindingInfo, cellPosition)
                        }
                    }
                    raceTrackGeographicMapCellTypeFactory <- JR.send(this$geographicMapInterface, "jm_getGeographicMapCellTypeFactory_0")
                    geographicMapCellTypeFactory <- GeographicMapCellTypeFactory.jm_getInstance_0()
                    if (JR.send(raceTrackGeographicMapCellTypeFactory, "jm_isPath_1", JR.send(geographicMapCellTypeFactory, "jm_get_1", geographicCellType))) {
                        JR.send(RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0(), "jm_track_1", cellPosition)
                    } else {
                        invisible(NULL)
                    }
                    NULL
                }, error = function(jerror) JR.caught(jerror))
                if (!is.null(jcaught1)) {
                    if (JR.instanceOf(jcaught1, Exception.jclass)) {
                        e <- jcaught1
                    commonSeps <- CommonSeps.jm_getInstance_0()
                    JR.send(JR.get(this$pathFindingInfoFactory, "logUtil"), "jm_put_4", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(commonSeps, "BRACKET_OPEN")), "jm_appendint_1", row), "jm_append_1", JR.get(commonSeps, "BRACKET_CLOSE")), "jm_append_1", JR.get(commonSeps, "BRACKET_OPEN")), "jm_appendint_1", column), "jm_append_1", "] in ["), "jm_appendint_1", JR.alength(this$mapArray)), "jm_append_1", JR.get(commonSeps, "BRACKET_CLOSE")), "jm_append_1", JR.get(commonSeps, "BRACKET_OPEN")), "jm_appendint_1", JR.alength(JR.aget(this$mapArray, 0))), "jm_append_1", JR.get(commonSeps, "BRACKET_CLOSE"))), this, "visit", e)
                    JR.throw(e)
                    } else JR.throw(jcaught1)
                }
}
JR.defineMethod(BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jclass, "jm_visit_2", BasePathFindingInfoFactory_RaceTrackGeographicMapCellPositionFactoryInitVisitor.jvm_visit_2)




