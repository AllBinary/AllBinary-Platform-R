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

BasicGeographicMapUtil.jclass <- JR.newClass("BasicGeographicMapUtil", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
BasicGeographicMapUtil.jcell_instance <- NULL
BasicGeographicMapUtil.jclinitDone <- FALSE
BasicGeographicMapUtil.jclinit <- function() {
    if (!BasicGeographicMapUtil.jclinitDone) {
        BasicGeographicMapUtil.jclinitDone <<- TRUE
        BasicGeographicMapUtil.jcell_instance <<- BasicGeographicMapUtil.jnew_0()
    }
    invisible(NULL)
}
BasicGeographicMapUtil.jstatic_instance <- function() { BasicGeographicMapUtil.jclinit(); BasicGeographicMapUtil.jcell_instance }
BasicGeographicMapUtil.jsetstatic_instance <- function(jvalue) { BasicGeographicMapUtil.jclinit(); BasicGeographicMapUtil.jcell_instance <<- jvalue; invisible(jvalue) }

BasicGeographicMapUtil.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}
BasicGeographicMapUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicGeographicMapUtil.jfields(this)
    invisible(this)
}
BasicGeographicMapUtil.jnew_0 <- function() { this <- JR.newObject(BasicGeographicMapUtil.jclass); BasicGeographicMapUtil.jinit_0(this); this }

BasicGeographicMapUtil.jm_getInstance_0 <- function() {
        return(BasicGeographicMapUtil.jstatic_instance())
}

BasicGeographicMapUtil.jvm_getBorderingRow_2 <- function(this, direction, oldGeographicMapCellPosition) {
        LOCATION_CHANGE <- 1
        repeat {
            jswitch1 <- direction
            jmatched1 <- FALSE
            jdefault1 <- !(FALSE || JR.equals(jswitch1, 0) || JR.equals(jswitch1, 1) || JR.equals(jswitch1, 2) || JR.equals(jswitch1, 3))
            if (jmatched1 || JR.equals(jswitch1, 0)) {
            jmatched1 <- TRUE
                return(JR.send(oldGeographicMapCellPosition, "jm_getRow_0"))
            }
            if (jmatched1 || JR.equals(jswitch1, 1)) {
            jmatched1 <- TRUE
                return(JR.send(oldGeographicMapCellPosition, "jm_getRow_0"))
            }
            if (jmatched1 || JR.equals(jswitch1, 2)) {
            jmatched1 <- TRUE
                return(JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getRow_0") + LOCATION_CHANGE))
            }
            if (jmatched1 || JR.equals(jswitch1, 3)) {
            jmatched1 <- TRUE
                return(JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getRow_0") - LOCATION_CHANGE))
            }
            if (jmatched1 || jdefault1) {
            jmatched1 <- TRUE
                JR.throw(Exception.jnew_1("Only Four Directions"))
            }
            break
        }
}
JR.defineMethod(BasicGeographicMapUtil.jclass, "jm_getBorderingRow_2", BasicGeographicMapUtil.jvm_getBorderingRow_2)

BasicGeographicMapUtil.jvm_getBorderingColumn_2 <- function(this, direction, oldGeographicMapCellPosition) {
        LOCATION_CHANGE <- 1
        repeat {
            jswitch1 <- direction
            jmatched1 <- FALSE
            jdefault1 <- !(FALSE || JR.equals(jswitch1, 0) || JR.equals(jswitch1, 1) || JR.equals(jswitch1, 2) || JR.equals(jswitch1, 3))
            if (jmatched1 || JR.equals(jswitch1, 0)) {
            jmatched1 <- TRUE
                return(JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getColumn_0") - LOCATION_CHANGE))
            }
            if (jmatched1 || JR.equals(jswitch1, 1)) {
            jmatched1 <- TRUE
                return(JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getColumn_0") + LOCATION_CHANGE))
            }
            if (jmatched1 || JR.equals(jswitch1, 2)) {
            jmatched1 <- TRUE
                return(JR.send(oldGeographicMapCellPosition, "jm_getColumn_0"))
            }
            if (jmatched1 || JR.equals(jswitch1, 3)) {
            jmatched1 <- TRUE
                return(JR.send(oldGeographicMapCellPosition, "jm_getColumn_0"))
            }
            if (jmatched1 || jdefault1) {
            jmatched1 <- TRUE
                JR.throw(Exception.jnew_1("Only Four Directions"))
            }
            break
        }
}
JR.defineMethod(BasicGeographicMapUtil.jclass, "jm_getBorderingColumn_2", BasicGeographicMapUtil.jvm_getBorderingColumn_2)

BasicGeographicMapUtil.jvm_isSameCellPosition_2 <- function(this, fromGeographicMapCellPosition, toGeographicMapCellPosition) {
        fromColumn <- JR.send(fromGeographicMapCellPosition, "jm_getColumn_0")
        fromRow <- JR.send(fromGeographicMapCellPosition, "jm_getRow_0")
        goColumn <- JR.send(toGeographicMapCellPosition, "jm_getColumn_0")
        goRow <- JR.send(toGeographicMapCellPosition, "jm_getRow_0")
        if (fromColumn == goColumn && fromRow == goRow) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(BasicGeographicMapUtil.jclass, "jm_isSameCellPosition_2", BasicGeographicMapUtil.jvm_isSameCellPosition_2)

BasicGeographicMapUtil.jvm_createAllBinaryTiledLayerArray_1 <- function(this, geographicMapInterfaceArray) {
        tiledLayerArray <- JR.newArray(NULL, JR.alength(geographicMapInterfaceArray))
        return(JR.send(this, "jm_getAllBinaryTiledLayerArray_3", geographicMapInterfaceArray, tiledLayerArray, 0))
}
JR.defineMethod(BasicGeographicMapUtil.jclass, "jm_createAllBinaryTiledLayerArray_1", BasicGeographicMapUtil.jvm_createAllBinaryTiledLayerArray_1)

BasicGeographicMapUtil.jvm_getAllBinaryTiledLayerArray_3 <- function(this, geographicMapInterfaceArray, tiledLayerArray, startIndex) {
        geographicMapInterface <- NULL
        size <- JR.alength(geographicMapInterfaceArray)
        count <- 0
        {
            index <- JR.i32(size + startIndex)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= startIndex) {
            geographicMapInterface <- JR.aget(geographicMapInterfaceArray, index)
            JR.aset(tiledLayerArray, { jvalue <- count; count <- JR.i32(jvalue + 1); jvalue }, JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"))
            }
        }
        return(tiledLayerArray)
}
JR.defineMethod(BasicGeographicMapUtil.jclass, "jm_getAllBinaryTiledLayerArray_3", BasicGeographicMapUtil.jvm_getAllBinaryTiledLayerArray_3)

BasicGeographicMapUtil.jvm_move_3 <- function(this, geographicMapInterfaceArray, dx, dy) {
        geographicMapInterface <- NULL
        size <- JR.alength(geographicMapInterfaceArray)
        {
            index <- size
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            geographicMapInterface <- JR.aget(geographicMapInterfaceArray, index)
            JR.send(JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_moveDXY_2", dx, dy)
            }
        }
}
JR.defineMethod(BasicGeographicMapUtil.jclass, "jm_move_3", BasicGeographicMapUtil.jvm_move_3)

BasicGeographicMapUtil.jvm_setPosition_3 <- function(this, geographicMapInterfaceArray, x, y) {
        geographicMapInterface <- NULL
        size <- JR.alength(geographicMapInterfaceArray)
        {
            index <- size
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            geographicMapInterface <- JR.aget(geographicMapInterfaceArray, index)
            JR.send(JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_setPosition_3", x, y, JR.send(JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0"), "jm_getZP_0"))
            }
        }
}
JR.defineMethod(BasicGeographicMapUtil.jclass, "jm_setPosition_3", BasicGeographicMapUtil.jvm_setPosition_3)



