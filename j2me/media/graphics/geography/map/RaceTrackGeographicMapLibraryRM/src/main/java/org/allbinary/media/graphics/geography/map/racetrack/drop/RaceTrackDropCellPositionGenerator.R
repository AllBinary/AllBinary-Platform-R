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
# package org.allbinary.media.graphics.geography.map.racetrack.drop

RaceTrackDropCellPositionGenerator.jclass <- JR.newClass("RaceTrackDropCellPositionGenerator", function() BaseDropCellPositionGenerator.jclass, function() list(),
    list(list = NULL, timeDelayHelper = NULL, STRAIGHTAWAY = 0, raceTrackGeographicMap = NULL, raceTrackGeographicMapCellTypeFactory = NULL, basicArrayListUtil = NULL), FALSE)
RaceTrackDropCellPositionGenerator.jclinitDone <- FALSE
RaceTrackDropCellPositionGenerator.jclinit <- function() {
    if (!RaceTrackDropCellPositionGenerator.jclinitDone) {
        RaceTrackDropCellPositionGenerator.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RaceTrackDropCellPositionGenerator.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
    this$STRAIGHTAWAY <- 4
    this$raceTrackGeographicMap <- NullRaceTrackGeographicMap.jstatic_NULL_RACE_TRACK_GEOGRAPHIC_MAP()
    this$raceTrackGeographicMapCellTypeFactory <- GeographicMapCellTypeFactory.jm_getInstance_0()
    this$basicArrayListUtil <- BasicArrayListUtil.jm_getInstance_0()
    invisible(NULL)
}

RaceTrackDropCellPositionGenerator.jinit_0 <- function(this) {
    BaseDropCellPositionGenerator.jinit_0(this)
    RaceTrackDropCellPositionGenerator.jfields(this)
        this$timeDelayHelper <- TimeDelayHelper.jnew_1(10000)
    invisible(this)
}
RaceTrackDropCellPositionGenerator.jnew_0 <- function() { this <- JR.newObject(RaceTrackDropCellPositionGenerator.jclass); RaceTrackDropCellPositionGenerator.jinit_0(this); this }

RaceTrackDropCellPositionGenerator.jvm_init_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
}
JR.defineMethod(RaceTrackDropCellPositionGenerator.jclass, "jm_init_0", RaceTrackDropCellPositionGenerator.jvm_init_0)

RaceTrackDropCellPositionGenerator.jvm_isDropAllowedAt_1 <- function(this, geographicMapCellPosition) {
        raceTrackGeographicMapCellType <- JR.send(this$raceTrackGeographicMap, "jm_getCellTypeAt_1", geographicMapCellPosition)
        raceTrackGeographicMapCellTypeFactory <- this$raceTrackGeographicMapCellTypeFactory
        if (JR.same(raceTrackGeographicMapCellType, JR.get(raceTrackGeographicMapCellTypeFactory, "HORIZONTAL_STRAIGHT_ROAD_CELL_TYPE")) || JR.same(raceTrackGeographicMapCellType, JR.get(raceTrackGeographicMapCellTypeFactory, "VERTICAL_STRAIGHT_ROAD_CELL_TYPE"))) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(RaceTrackDropCellPositionGenerator.jclass, "jm_isDropAllowedAt_1", RaceTrackDropCellPositionGenerator.jvm_isDropAllowedAt_1)

RaceTrackDropCellPositionGenerator.jvm_update_2 <- function(this, allBinaryGameLayerManager, geographicMapInterface) {
        JR.send(this, "jm_init_0")
        baseRaceTrackGeographicMap <- geographicMapInterface
        this$raceTrackGeographicMap <- baseRaceTrackGeographicMap
        this$raceTrackGeographicMapCellTypeFactory <- JR.send(baseRaceTrackGeographicMap, "jm_getGeographicMapCellTypeFactory_0")
        roadGeographicMapCellHistory <- RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0()
        trackedList <- JR.send(roadGeographicMapCellHistory, "jm_getTracked_0")
        geographicMapCellPosition <- NULL
        lastIndex <- JR.i32(JR.send(trackedList, "jm_size_0") - 1)
        total <- 0
        ahead <- 0
        {
            index <- lastIndex
            while (index > 0) {
            geographicMapCellPosition <- JR.send(trackedList, "jm_get_1", index)
            total <- 0
            ahead <- index
            while (JR.send(this, "jm_isDropAllowedAt_1", JR.send(trackedList, "jm_get_1", ahead))) {
                total <- JR.i32(total + 1)
                if (total > this$STRAIGHTAWAY) {
                    JR.send(this$list, "jm_add_1", geographicMapCellPosition)
                    break
                }
                ahead <- JR.i32(ahead + 1)
                if (ahead > lastIndex) {
                    break
                }
            }
                index <- JR.i32(index - 1)
            }
        }
        size <- JR.send(this$list, "jm_size_0")
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            JR.send(this, "jm_drop_2", allBinaryGameLayerManager, index)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(RaceTrackDropCellPositionGenerator.jclass, "jm_update_2", RaceTrackDropCellPositionGenerator.jvm_update_2)

RaceTrackDropCellPositionGenerator.jvm_processTick_1 <- function(this, allBinaryLayerManager) {
        if (JR.send(this$timeDelayHelper, "jm_isTime_1", JR.get(GameTickTimeDelayHelperFactory.jm_getInstance_0(), "startTime"))) {
            index <- JR.send(this$basicArrayListUtil, "jm_getRandomIndex_1", this$list)
            JR.send(this, "jm_drop_2", allBinaryLayerManager, index)
        }
}
JR.defineMethod(RaceTrackDropCellPositionGenerator.jclass, "jm_processTick_1", RaceTrackDropCellPositionGenerator.jvm_processTick_1)

RaceTrackDropCellPositionGenerator.jvm_drop_2 <- function(this, allBinaryLayerManager, index) {
        JR.throw(Exception.jnew_1(JR.get(CommonStrings.jm_getInstance_0(), "NOT_IMPLEMENTED")))
}
JR.defineMethod(RaceTrackDropCellPositionGenerator.jclass, "jm_drop_2", RaceTrackDropCellPositionGenerator.jvm_drop_2)



