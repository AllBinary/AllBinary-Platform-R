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
# package org.allbinary.game.media.graphics.geography.map.racetrack

DynamicRaceTracksPathPrinter.jclass <- JR.newClass("DynamicRaceTracksPathPrinter", function() RaceTracksPathPrinter.jclass, function() list(),
    list(logUtil = NULL), FALSE)
DynamicRaceTracksPathPrinter.jclinitDone <- FALSE
DynamicRaceTracksPathPrinter.jclinit <- function() {
    if (!DynamicRaceTracksPathPrinter.jclinitDone) {
        DynamicRaceTracksPathPrinter.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DynamicRaceTracksPathPrinter.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
DynamicRaceTracksPathPrinter.jinit_0 <- function(this) {
    RaceTracksPathPrinter.jinit_0(this)
    DynamicRaceTracksPathPrinter.jfields(this)
    invisible(this)
}
DynamicRaceTracksPathPrinter.jnew_0 <- function() { this <- JR.newObject(DynamicRaceTracksPathPrinter.jclass); DynamicRaceTracksPathPrinter.jinit_0(this); this }

DynamicRaceTracksPathPrinter.jvm_printAllPaths_3 <- function(this, raceTrackGeographicMapInterfaceFactoryInterface, pathFindingInfo, size) {
        jcaught1 <- tryCatch({
            {
                index <- 0
                while (index < size) {
                geographicMapInterface <- JR.send(raceTrackGeographicMapInterfaceFactoryInterface, "jm_getTrackInstance_1", JR.send(SmallIntegerSingletonFactory.jm_getInstance_0(), "jm_getAt_1", index))
                list <- JR.send(PathGenerator.jm_getInstance_0(), "jm_createList_4", geographicMapInterface, RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0(), pathFindingInfo, 10)
                JR.println(JR.str(JR.concat("Track ", JR.str(index))))
                JR.send(this, "jm_printPaths_1", list)
                    index <- JR.i32(index + 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "PROCESS"), e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(DynamicRaceTracksPathPrinter.jclass, "jm_printAllPaths_3", DynamicRaceTracksPathPrinter.jvm_printAllPaths_3)



