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
# package org.allbinary.media.graphics.geography.map

GeographicMapCellHistoryProgress.jclass <- JR.newClass("GeographicMapCellHistoryProgress", function() GeographicMapCellHistoryProgressBase.jclass, function() list(),
    list(totalVisitedArray = NULL, geographicMapCellHistoryArray = NULL), FALSE)
GeographicMapCellHistoryProgress.jclinitDone <- FALSE
GeographicMapCellHistoryProgress.jclinit <- function() {
    if (!GeographicMapCellHistoryProgress.jclinitDone) {
        GeographicMapCellHistoryProgress.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeographicMapCellHistoryProgress.jfields <- function(this) {
    this$totalVisitedArray <- JR.get(NullUtil.jm_getInstance_0(), "NULL_INT_ARRAY")
    this$geographicMapCellHistoryArray <- GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY()
    invisible(NULL)
}

GeographicMapCellHistoryProgress.jinit_1 <- function(this, geographicMapCellHistoryArray) {
    GeographicMapCellHistoryProgressBase.jinit_0(this)
    GeographicMapCellHistoryProgress.jfields(this)
        this$geographicMapCellHistoryArray <- geographicMapCellHistoryArray
        JR.send(this, "jm_init_0")
    invisible(this)
}
GeographicMapCellHistoryProgress.jnew_1 <- function(jp1) { this <- JR.newObject(GeographicMapCellHistoryProgress.jclass); GeographicMapCellHistoryProgress.jinit_1(this, jp1); this }

GeographicMapCellHistoryProgress.jvm_init_0 <- function(this) {
        this$totalVisitedArray <- JR.newArray(0, JR.alength(this$geographicMapCellHistoryArray))
}
JR.defineMethod(GeographicMapCellHistoryProgress.jclass, "jm_init_0", GeographicMapCellHistoryProgress.jvm_init_0)

GeographicMapCellHistoryProgress.jvm_isAnyProgress_0 <- function(this) {
        isProgressing <- FALSE
        size <- JR.alength(this$geographicMapCellHistoryArray)
        currentTotalVisited <- 0
        totalVisited <- 0
        {
            index <- 0
            while (index < size) {
            totalVisited <- JR.send(JR.aget(this$geographicMapCellHistoryArray, index), "jm_getTotalVisited_0")
            currentTotalVisited <- JR.aget(this$totalVisitedArray, index)
            if (currentTotalVisited < totalVisited) {
                isProgressing <- TRUE
                JR.aset(this$totalVisitedArray, index, totalVisited)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(isProgressing)
}
JR.defineMethod(GeographicMapCellHistoryProgress.jclass, "jm_isAnyProgress_0", GeographicMapCellHistoryProgress.jvm_isAnyProgress_0)



