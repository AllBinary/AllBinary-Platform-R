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

GeographicMapCellHistory.jclass <- JR.newClass("GeographicMapCellHistory", function() JObject.jclass, function() list(UpdateMyFontInterface.jclass),
    list(logUtil = NULL, booleanFactory = NULL, list = NULL, visitedList = NULL, MISSED_INFO = NULL, animation = NULL, myFontProcessor = NULL, totalVisited = 0, halfWidth = 0, fontHeight = 0, RED = 0), FALSE)
GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY <- NULL
GeographicMapCellHistory.jclinitDone <- FALSE
GeographicMapCellHistory.jclinit <- function() {
    if (!GeographicMapCellHistory.jclinitDone) {
        GeographicMapCellHistory.jclinitDone <<- TRUE
        GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY <<- JR.newArray(NULL, 0)
    }
    invisible(NULL)
}
GeographicMapCellHistory.jstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY <- function() { GeographicMapCellHistory.jclinit(); GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY }
GeographicMapCellHistory.jsetstatic_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY <- function(jvalue) { GeographicMapCellHistory.jclinit(); GeographicMapCellHistory.jcell_NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY <<- jvalue; invisible(jvalue) }

GeographicMapCellHistory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$booleanFactory <- BooleanFactory.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$MISSED_INFO <- "Missed"
    this$animation <- TextAnimation.jnew_2(this$MISSED_INFO, AnimationBehavior.jm_getInstance_0())
    this$myFontProcessor <- UpdateMyFontProcessor.jnew_1(this)
    invisible(NULL)
    this$halfWidth <- 0
    this$fontHeight <- 0
    this$RED <- JR.send(JR.get(BasicColorFactory.jm_getInstance_0(), "RED"), "jm_intValue_0")
    invisible(NULL)
}

GeographicMapCellHistory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GeographicMapCellHistory.jfields(this)
        this$list <- BasicArrayListD.jnew_0()
        this$visitedList <- BasicArrayListD.jnew_0()
        JR.send(this, "jm_init_0")
    invisible(this)
}
GeographicMapCellHistory.jnew_0 <- function() { this <- JR.newObject(GeographicMapCellHistory.jclass); GeographicMapCellHistory.jinit_0(this); this }

GeographicMapCellHistory.jvm_updateMeasurement_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        this$fontHeight <- JR.send(font, "jm_getHeight_0")
        this$myFontProcessor <- MyFontProcessor.jm_getInstance_0()
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_updateMeasurement_1", GeographicMapCellHistory.jvm_updateMeasurement_1)

GeographicMapCellHistory.jvm_getTotalVisited_0 <- function(this) {
        return(this$totalVisited)
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_getTotalVisited_0", GeographicMapCellHistory.jvm_getTotalVisited_0)

GeographicMapCellHistory.jvm_getTotalNotVisited_0 <- function(this) {
        return(JR.i32(JR.send(this, "jm_getSize_0") - this$totalVisited))
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_getTotalNotVisited_0", GeographicMapCellHistory.jvm_getTotalNotVisited_0)

GeographicMapCellHistory.jvm_getSize_0 <- function(this) {
        return(JR.send(this$list, "jm_size_0"))
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_getSize_0", GeographicMapCellHistory.jvm_getSize_0)

GeographicMapCellHistory.jvm_trackAll_1 <- function(this, list) {
        size <- JR.send(list, "jm_size_0")
        JR.send(this$list, "jm_ensureCapacity_1", size)
        JR.send(this$visitedList, "jm_ensureCapacity_1", size)
        geographicMapCellPosition <- NULL
        {
            index <- 0
            while (index < size) {
            geographicMapCellPosition <- JR.send(list, "jm_get_1", index)
            JR.send(this, "jm_track_1", geographicMapCellPosition)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_trackAll_1", GeographicMapCellHistory.jvm_trackAll_1)

GeographicMapCellHistory.jvm_track_1 <- function(this, geographicMapCellPosition) {
        if (!JR.send(this$list, "jm_contains_1", geographicMapCellPosition)) {
            JR.send(this$list, "jm_add_1", geographicMapCellPosition)
            JR.send(this$visitedList, "jm_add_1", JR.get(this$booleanFactory, "FALSE_"))
        }
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_track_1", GeographicMapCellHistory.jvm_track_1)

GeographicMapCellHistory.jvm_getTracked_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_getTracked_0", GeographicMapCellHistory.jvm_getTracked_0)

GeographicMapCellHistory.jvm_getVisited_0 <- function(this) {
        return(this$visitedList)
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_getVisited_0", GeographicMapCellHistory.jvm_getVisited_0)

GeographicMapCellHistory.jvm_getAfterIfNotLast_1 <- function(this, geographicMapCellPosition) {
        localList <- this$list
        index <- JR.send(localList, "jm_indexOf_1", geographicMapCellPosition)
        if (JR.send(localList, "jm_size_0") > JR.i32(index + 1)) {
            return(JR.send(localList, "jm_get_1", JR.i32(index + 1)))
        }
        return(geographicMapCellPosition)
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_getAfterIfNotLast_1", GeographicMapCellHistory.jvm_getAfterIfNotLast_1)

GeographicMapCellHistory.jvm_getFirstUnvisited_0 <- function(this) {
        localList <- this$list
        localVisitedList <- this$visitedList
        size <- JR.send(localVisitedList, "jm_size_0")
        value <- NULL
        {
            index <- 0
            while (index < size) {
            value <- JR.send(this$visitedList, "jm_get_1", index)
            if (JR.same(value, JR.get(this$booleanFactory, "FALSE_"))) {
                return(JR.send(localList, "jm_get_1", index))
            }
                index <- JR.i32(index + 1)
            }
        }
        return(JR.send(localList, "jm_get_1", 0))
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_getFirstUnvisited_0", GeographicMapCellHistory.jvm_getFirstUnvisited_0)

GeographicMapCellHistory.jvm_getFirstUnvisitedIndex_0 <- function(this) {
        localVisitedList <- this$visitedList
        size <- JR.send(localVisitedList, "jm_size_0")
        value <- NULL
        {
            index <- 0
            while (index < size) {
            value <- JR.send(this$visitedList, "jm_get_1", index)
            if (JR.same(value, JR.get(this$booleanFactory, "FALSE_"))) {
                return(index)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(0)
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_getFirstUnvisitedIndex_0", GeographicMapCellHistory.jvm_getFirstUnvisitedIndex_0)

GeographicMapCellHistory.jvm_getInPathButNotTracked_1 <- function(this, pathList) {
        inPathButNotTrackedList <- BasicArrayListD.jnew_0()
        localList <- this$list
        size <- JR.send(pathList, "jm_size_0")
        geographicMapCellPosition <- NULL
        {
            index <- 0
            while (index < size) {
            geographicMapCellPosition <- JR.send(pathList, "jm_get_1", index)
            if (!JR.send(localList, "jm_contains_1", geographicMapCellPosition)) {
                JR.send(inPathButNotTrackedList, "jm_add_1", geographicMapCellPosition)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(inPathButNotTrackedList)
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_getInPathButNotTracked_1", GeographicMapCellHistory.jvm_getInPathButNotTracked_1)

GeographicMapCellHistory.jvm_isVisited_1 <- function(this, geographicMapCellPosition) {
        index <- JR.send(this$list, "jm_indexOf_1", geographicMapCellPosition)
        if (index != JR.i32(-1)) {
            value <- JR.send(this$visitedList, "jm_get_1", index)
            if (JR.same(value, JR.get(this$booleanFactory, "TRUE_"))) {
                return(TRUE)
            }
        } else {
            invisible(NULL)
        }
        return(FALSE)
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_isVisited_1", GeographicMapCellHistory.jvm_isVisited_1)

GeographicMapCellHistory.jvm_visit_1 <- function(this, geographicMapCellPosition) {
        index <- JR.send(this$list, "jm_indexOf_1", geographicMapCellPosition)
        value <- NULL
        if (index != JR.i32(-1)) {
            value <- JR.send(this$visitedList, "jm_get_1", index)
            TRUE_ <- JR.get(this$booleanFactory, "TRUE_")
            if (!JR.same(value, TRUE_)) {
                JR.send(this$visitedList, "jm_set_2", index, TRUE_)
                this$totalVisited <- JR.i32(this$totalVisited + 1)
                return(TRUE)
            }
        } else {
            invisible(NULL)
        }
        return(FALSE)
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_visit_1", GeographicMapCellHistory.jvm_visit_1)

GeographicMapCellHistory.jvm_isAllVisited_0 <- function(this) {
        if (this$totalVisited == JR.i32(JR.send(this, "jm_getSize_0") - 1)) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_isAllVisited_0", GeographicMapCellHistory.jvm_isAllVisited_0)

GeographicMapCellHistory.jvm_isAllVisited2_0 <- function(this) {
        if (this$totalVisited == JR.send(this, "jm_getSize_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_isAllVisited2_0", GeographicMapCellHistory.jvm_isAllVisited2_0)

GeographicMapCellHistory.jvm_isPortionVisited_1 <- function(this, basicDecimal) {
        size <- JR.send(this, "jm_getSize_0")
        numberRequired <- JR.idiv((JR.shl(size, JR.send(basicDecimal, "jm_getScaledFactor_0"))), JR.i32(JR.send(basicDecimal, "jm_getUnscaled_0")))
        numberNotVisited <- JR.i32(JR.i32(JR.send(this, "jm_getSize_0") - 1) - this$totalVisited)
        if (JR.i32(size - numberNotVisited) > numberRequired) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_isPortionVisited_1", GeographicMapCellHistory.jvm_isPortionVisited_1)

GeographicMapCellHistory.jvm_reset_0 <- function(this) {
        localVisitedList <- this$visitedList
        localFalseBoolean <- JR.get(this$booleanFactory, "FALSE_")
        size <- JR.send(localVisitedList, "jm_size_0")
        {
            index <- JR.i32(size - 1)
            while (index >= 0) {
            JR.send(localVisitedList, "jm_set_2", index, localFalseBoolean)
                index <- JR.i32(index - 1)
            }
        }
        this$totalVisited <- 0
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_reset_0", GeographicMapCellHistory.jvm_reset_0)

GeographicMapCellHistory.jvm_paintNotVisitedRelativeToPoint_3 <- function(this, graphics, tiledLayer, point) {
        x <- JR.i32(JR.send(point, "jm_getX_0") - JR.send(tiledLayer, "jm_getXP_0"))
        y <- JR.i32(JR.send(point, "jm_getY_0") - JR.send(tiledLayer, "jm_getYP_0"))
        if (this$halfWidth == 0) {
            this$halfWidth <- (JR.shr(JR.send(JR.send(graphics, "jm_getFont_0"), "jm_stringWidth_1", this$MISSED_INFO), 1))
        }
        height <- JR.imul(2, this$fontHeight)
        JR.send(this$animation, "jm_paintXY_3", graphics, JR.i32(x + this$halfWidth), JR.i32(y + (height)))
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_paintNotVisitedRelativeToPoint_3", GeographicMapCellHistory.jvm_paintNotVisitedRelativeToPoint_3)

GeographicMapCellHistory.jvm_paintNotVisited_2 <- function(this, graphics, geographicMapInterface) {
        jcaught1 <- tryCatch({
            JR.send(this$myFontProcessor, "jm_process_1", graphics)
            JR.send(graphics, "jm_setColor_1", this$RED)
            localVisitedList <- this$visitedList
            size <- JR.send(localVisitedList, "jm_size_0")
            geographicMapCellPosition <- NULL
            isCellVisitedBoolean <- NULL
            {
                index <- size
                while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
                geographicMapCellPosition <- JR.send(this$list, "jm_get_1", index)
                isCellVisitedBoolean <- JR.send(localVisitedList, "jm_get_1", index)
                if (!JR.send(isCellVisitedBoolean, "jm_booleanValue_0")) {
                    JR.send(this, "jm_paintNotVisitedRelativeToPoint_3", graphics, JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), JR.send(geographicMapCellPosition, "jm_getPoint_0"))
                }
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "paintNotVisited", e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_paintNotVisited_2", GeographicMapCellHistory.jvm_paintNotVisited_2)

GeographicMapCellHistory.jvm_init_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.send(this$visitedList, "jm_clear_0")
        this$totalVisited <- 0
}
JR.defineMethod(GeographicMapCellHistory.jclass, "jm_init_0", GeographicMapCellHistory.jvm_init_0)



