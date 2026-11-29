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

BasicGeographicMap.jclass <- JR.newClass("BasicGeographicMap", function() SimpleGeographicMap.jclass, function() list(GeographicMapInterface.jclass),
    list(mathUtil = NULL, geographicMapCellPositionFactory = NULL, geographicMapCellPositionFactoryInterface = NULL, geographicMapCellTypeFactory = NULL), FALSE)
BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY <- NULL
BasicGeographicMap.jclinitDone <- FALSE
BasicGeographicMap.jclinit <- function() {
    if (!BasicGeographicMap.jclinitDone) {
        BasicGeographicMap.jclinitDone <<- TRUE
        BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY <<- JR.newArray(NULL, 0)
    }
    invisible(NULL)
}
BasicGeographicMap.jstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY <- function() { BasicGeographicMap.jclinit(); BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY }
BasicGeographicMap.jsetstatic_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY <- function(jvalue) { BasicGeographicMap.jclinit(); BasicGeographicMap.jcell_NULL_BASIC_GEOGRAPHIC_MAP_ARRAY <<- jvalue; invisible(jvalue) }

BasicGeographicMap.jfields <- function(this) {
    this$mathUtil <- MathUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicGeographicMap.jinit_9 <- function(this, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor, geographicMapCellPositionFactoryInterface, geographicMapCellPositionBaseFactory, geographicMapCellTypeFactory) {
        SimpleGeographicMap.jinit_6(this, id, name, cellTypeIdToGeographicMapCellType, tiledLayer, foregroundBasicColor, backgroundBasicColor)
        BasicGeographicMap.jfields(this)
        this$geographicMapCellPositionFactoryInterface <- geographicMapCellPositionFactoryInterface
        this$geographicMapCellPositionFactory <- JR.send(geographicMapCellPositionBaseFactory, "jm_getInstance_1", this)
        this$geographicMapCellTypeFactory <- geographicMapCellTypeFactory
    invisible(this)
}
BasicGeographicMap.jnew_9 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9) { this <- JR.newObject(BasicGeographicMap.jclass); BasicGeographicMap.jinit_9(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8, jp9); this }

BasicGeographicMap.jvm_getCellPosition_2 <- function(this, direction, oldGeographicMapCellPosition) {
        repeat {
            jswitch1 <- direction
            jmatched1 <- FALSE
            jdefault1 <- !(FALSE || JR.equals(jswitch1, 0) || JR.equals(jswitch1, 1) || JR.equals(jswitch1, 2) || JR.equals(jswitch1, 3))
            if (jmatched1 || JR.equals(jswitch1, 0)) {
            jmatched1 <- TRUE
                return(JR.send(this$geographicMapCellPositionFactory, "jm_getAt_2", JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getColumn_0") - 1), JR.send(oldGeographicMapCellPosition, "jm_getRow_0")))
            }
            if (jmatched1 || JR.equals(jswitch1, 1)) {
            jmatched1 <- TRUE
                return(JR.send(this$geographicMapCellPositionFactory, "jm_getAt_2", JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getColumn_0") + 1), JR.send(oldGeographicMapCellPosition, "jm_getRow_0")))
            }
            if (jmatched1 || JR.equals(jswitch1, 2)) {
            jmatched1 <- TRUE
                return(JR.send(this$geographicMapCellPositionFactory, "jm_getAt_2", JR.send(oldGeographicMapCellPosition, "jm_getColumn_0"), JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getRow_0") - 1)))
            }
            if (jmatched1 || JR.equals(jswitch1, 3)) {
            jmatched1 <- TRUE
                return(JR.send(this$geographicMapCellPositionFactory, "jm_getAt_2", JR.send(oldGeographicMapCellPosition, "jm_getColumn_0"), JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getRow_0") + 1)))
            }
            if (jmatched1 || jdefault1) {
            jmatched1 <- TRUE
                JR.throw(Exception.jnew_1("Only Four Directions"))
            }
            break
        }
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getCellPosition_2", BasicGeographicMap.jvm_getCellPosition_2)

BasicGeographicMap.jvm_getCellPositionNoThrow_2 <- function(this, direction, oldGeographicMapCellPosition) {
        repeat {
            jswitch1 <- direction
            jmatched1 <- FALSE
            jdefault1 <- !(FALSE || JR.equals(jswitch1, 0) || JR.equals(jswitch1, 1) || JR.equals(jswitch1, 2) || JR.equals(jswitch1, 3))
            if (jmatched1 || JR.equals(jswitch1, 0)) {
            jmatched1 <- TRUE
                if (JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getColumn_0") - 1) >= 0) {
                    return(JR.send(this$geographicMapCellPositionFactory, "jm_getAt_2", JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getColumn_0") - 1), JR.send(oldGeographicMapCellPosition, "jm_getRow_0")))
                } else {
                    return(SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
                }
            }
            if (jmatched1 || JR.equals(jswitch1, 1)) {
            jmatched1 <- TRUE
                if (JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getColumn_0") + 1) < JR.send(JR.send(this, "jm_getAllBinaryTiledLayer_0"), "jm_getColumns_0")) {
                    return(JR.send(this$geographicMapCellPositionFactory, "jm_getAt_2", JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getColumn_0") + 1), JR.send(oldGeographicMapCellPosition, "jm_getRow_0")))
                } else {
                    return(SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
                }
            }
            if (jmatched1 || JR.equals(jswitch1, 2)) {
            jmatched1 <- TRUE
                if (JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getRow_0") - 1) >= 0) {
                    return(JR.send(this$geographicMapCellPositionFactory, "jm_getAt_2", JR.send(oldGeographicMapCellPosition, "jm_getColumn_0"), JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getRow_0") - 1)))
                } else {
                    return(SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
                }
            }
            if (jmatched1 || JR.equals(jswitch1, 3)) {
            jmatched1 <- TRUE
                if (JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getRow_0") + 1) < JR.send(JR.send(this, "jm_getAllBinaryTiledLayer_0"), "jm_getRows_0")) {
                    return(JR.send(this$geographicMapCellPositionFactory, "jm_getAt_2", JR.send(oldGeographicMapCellPosition, "jm_getColumn_0"), JR.i32(JR.send(oldGeographicMapCellPosition, "jm_getRow_0") + 1)))
                } else {
                    return(SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
                }
            }
            if (jmatched1 || jdefault1) {
            jmatched1 <- TRUE
                return(SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
            }
            break
        }
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getCellPositionNoThrow_2", BasicGeographicMap.jvm_getCellPositionNoThrow_2)

BasicGeographicMap.jvm_isOfFourDirections_2 <- function(this, oldGeographicMapCellPosition, newGeographicMapCellPosition) {
        {
            index <- 0
            while (index < 4) {
            if (JR.same(newGeographicMapCellPosition, JR.send(this, "jm_getCellPositionNoThrow_2", index, oldGeographicMapCellPosition))) {
                return(TRUE)
            }
                index <- JR.i32(index + 1)
            }
        }
        return(FALSE)
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_isOfFourDirections_2", BasicGeographicMap.jvm_isOfFourDirections_2)

BasicGeographicMap.jvm_getCellPositionAtXY_2 <- function(this, x, y) {
        allBinaryTiledLayer <- JR.send(this, "jm_getAllBinaryTiledLayer_0")
        i_column <- JR.send(this$mathUtil, "jm_abs_1", JR.idiv(x, JR.send(allBinaryTiledLayer, "jm_getCellHeight_0")))
        i_row <- JR.send(this$mathUtil, "jm_abs_1", JR.idiv(y, JR.send(allBinaryTiledLayer, "jm_getCellWidth_0")))
        return(JR.send(this$geographicMapCellPositionFactory, "jm_getAt_2", i_column, i_row))
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getCellPositionAtXY_2", BasicGeographicMap.jvm_getCellPositionAtXY_2)

BasicGeographicMap.jvm_getCellPositionAtXYNoThrow_2 <- function(this, x, y) {
        allBinaryTiledLayer <- JR.send(this, "jm_getAllBinaryTiledLayer_0")
        i_column <- JR.send(this$mathUtil, "jm_abs_1", JR.idiv(x, JR.send(allBinaryTiledLayer, "jm_getCellHeight_0")))
        i_row <- JR.send(this$mathUtil, "jm_abs_1", JR.idiv(y, JR.send(allBinaryTiledLayer, "jm_getCellWidth_0")))
        if (JR.send(allBinaryTiledLayer, "jm_getColumns_0") > i_column && JR.send(allBinaryTiledLayer, "jm_getRows_0") > i_row) {
            jcaught1 <- tryCatch({
                return(JR.send(this$geographicMapCellPositionFactory, "jm_getAt_2", i_column, i_row))
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                return(SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
                } else JR.throw(jcaught1)
            }
        } else {
            return(SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())
        }
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getCellPositionAtXYNoThrow_2", BasicGeographicMap.jvm_getCellPositionAtXYNoThrow_2)

BasicGeographicMap.jvm_isOnMap_1 <- function(this, geographicMapCellPosition) {
        allBinaryTiledLayer <- JR.send(this, "jm_getAllBinaryTiledLayer_0")
        i_column <- JR.send(geographicMapCellPosition, "jm_getColumn_0")
        i_row <- JR.send(geographicMapCellPosition, "jm_getRow_0")
        if (JR.send(allBinaryTiledLayer, "jm_getColumns_0") > i_column && JR.send(allBinaryTiledLayer, "jm_getRows_0") > i_row) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_isOnMap_1", BasicGeographicMap.jvm_isOnMap_1)

BasicGeographicMap.jvm_getCellPositionAtNoThrow_5 <- function(this, x, y, x2, y2, geographicMapCellPositionList) {
        JR.send(geographicMapCellPositionList, "jm_clear_0")
        allBinaryTiledLayer <- JR.send(this, "jm_getAllBinaryTiledLayer_0")
        i_columnMin <- JR.send(this$mathUtil, "jm_abs_1", JR.idiv(x, JR.send(allBinaryTiledLayer, "jm_getCellHeight_0")))
        i_rowMin <- JR.send(this$mathUtil, "jm_abs_1", JR.idiv(y, JR.send(allBinaryTiledLayer, "jm_getCellWidth_0")))
        i_columnMax <- JR.i32(JR.send(this$mathUtil, "jm_abs_1", JR.idiv(x2, JR.send(allBinaryTiledLayer, "jm_getCellHeight_0"))) + 1)
        i_rowMax <- JR.i32(JR.send(this$mathUtil, "jm_abs_1", JR.idiv(y2, JR.send(allBinaryTiledLayer, "jm_getCellWidth_0"))) + 1)
        {
            columnIndex <- i_columnMin
            while (columnIndex < i_columnMax) {
            {
                rowIndex <- i_rowMin
                while (rowIndex < i_rowMax) {
                if (JR.send(allBinaryTiledLayer, "jm_getColumns_0") > columnIndex && JR.send(allBinaryTiledLayer, "jm_getRows_0") > rowIndex) {
                    JR.send(geographicMapCellPositionList, "jm_add_1", JR.send(this$geographicMapCellPositionFactory, "jm_getAt_2", columnIndex, rowIndex))
                }
                    rowIndex <- JR.i32(rowIndex + 1)
                }
            }
                columnIndex <- JR.i32(columnIndex + 1)
            }
        }
        return(geographicMapCellPositionList)
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getCellPositionAtNoThrow_5", BasicGeographicMap.jvm_getCellPositionAtNoThrow_5)

BasicGeographicMap.jvm_getCellPositionsAt_3 <- function(this, layer, currentCellPositionArray, cellPositionArray) {
        hasChanged <- FALSE
        size <- JR.alength(cellPositionArray)
        size2 <- JR.alength(JR.aget(cellPositionArray, 0))
        xPortion <- JR.idiv(JR.send(layer, "jm_getXP_0"), (JR.i32(size - 1)))
        yPortion <- JR.idiv(JR.send(layer, "jm_getYP_0"), (JR.i32(size - 1)))
        {
            index <- 0
            while (index < size) {
            {
                index2 <- 0
                while (index2 < size2) {
                x <- JR.imul(xPortion, index)
                y <- JR.imul(yPortion, index)
                JR.aset(JR.aget(cellPositionArray, index), index2, JR.send(this, "jm_getCellPositionAtXY_2", x, y))
                if (!JR.same(JR.aget(JR.aget(currentCellPositionArray, index), index2), JR.aget(JR.aget(cellPositionArray, index), index2))) {
                    hasChanged <- TRUE
                }
                    index2 <- JR.i32(index2 + 1)
                }
            }
                index <- JR.i32(index + 1)
            }
        }
        return(hasChanged)
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getCellPositionsAt_3", BasicGeographicMap.jvm_getCellPositionsAt_3)

BasicGeographicMap.jvm_getCellTypeAtXY_2 <- function(this, x, y) {
        cellPosition <- JR.send(this, "jm_getCellPositionAtXY_2", x, y)
        return(JR.send(this, "jm_getCellTypeAt_1", cellPosition))
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getCellTypeAtXY_2", BasicGeographicMap.jvm_getCellTypeAtXY_2)

BasicGeographicMap.jvm_getGeographicMapCellPositionFactory_0 <- function(this) {
        return(this$geographicMapCellPositionFactory)
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getGeographicMapCellPositionFactory_0", BasicGeographicMap.jvm_getGeographicMapCellPositionFactory_0)

BasicGeographicMap.jvm_getGeographicMapCellPositionFactoryInterface_0 <- function(this) {
        return(this$geographicMapCellPositionFactoryInterface)
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getGeographicMapCellPositionFactoryInterface_0", BasicGeographicMap.jvm_getGeographicMapCellPositionFactoryInterface_0)

BasicGeographicMap.jvm_getGeographicMapCellTypeFactory_0 <- function(this) {
        return(this$geographicMapCellTypeFactory)
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getGeographicMapCellTypeFactory_0", BasicGeographicMap.jvm_getGeographicMapCellTypeFactory_0)

BasicGeographicMap.jvm_getId_0 <- function(this) {
        return(JR.sendSuper(BasicGeographicMap.jclass, this, "jm_getId_0"))
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getId_0", BasicGeographicMap.jvm_getId_0)

BasicGeographicMap.jvm_getName_0 <- function(this) {
        return(JR.sendSuper(BasicGeographicMap.jclass, this, "jm_getName_0"))
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getName_0", BasicGeographicMap.jvm_getName_0)

BasicGeographicMap.jvm_reset_0 <- function(this) {
        JR.sendSuper(BasicGeographicMap.jclass, this, "jm_reset_0")
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_reset_0", BasicGeographicMap.jvm_reset_0)

BasicGeographicMap.jvm_getAllBinaryTiledLayer_0 <- function(this) {
        return(JR.sendSuper(BasicGeographicMap.jclass, this, "jm_getAllBinaryTiledLayer_0"))
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getAllBinaryTiledLayer_0", BasicGeographicMap.jvm_getAllBinaryTiledLayer_0)

BasicGeographicMap.jvm_getCellTypeFromMapCellTypeInt_1 <- function(this, cellTypeId) {
        return(JR.sendSuper(BasicGeographicMap.jclass, this, "jm_getCellTypeFromMapCellTypeInt_1", cellTypeId))
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getCellTypeFromMapCellTypeInt_1", BasicGeographicMap.jvm_getCellTypeFromMapCellTypeInt_1)

BasicGeographicMap.jvm_getCellTypeAt_1 <- function(this, cellPosition) {
        return(JR.sendSuper(BasicGeographicMap.jclass, this, "jm_getCellTypeAt_1", cellPosition))
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getCellTypeAt_1", BasicGeographicMap.jvm_getCellTypeAt_1)

BasicGeographicMap.jvm_getForegroundBasicColor_0 <- function(this) {
        return(JR.sendSuper(BasicGeographicMap.jclass, this, "jm_getForegroundBasicColor_0"))
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getForegroundBasicColor_0", BasicGeographicMap.jvm_getForegroundBasicColor_0)

BasicGeographicMap.jvm_getBackgroundBasicColor_0 <- function(this) {
        return(JR.sendSuper(BasicGeographicMap.jclass, this, "jm_getBackgroundBasicColor_0"))
}
JR.defineMethod(BasicGeographicMap.jclass, "jm_getBackgroundBasicColor_0", BasicGeographicMap.jvm_getBackgroundBasicColor_0)



