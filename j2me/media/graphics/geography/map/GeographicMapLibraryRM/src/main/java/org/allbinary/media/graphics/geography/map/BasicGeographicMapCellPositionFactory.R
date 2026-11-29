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

BasicGeographicMapCellPositionFactory.jclass <- JR.newClass("BasicGeographicMapCellPositionFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, geographicMapCellPositionArray = NULL, geographicMapInterface = NULL, geographicMapCellPositionFactoryInterface = NULL, columns = 0, rows = 0, tiledLayer = NULL), FALSE)
BasicGeographicMapCellPositionFactory.jclinitDone <- FALSE
BasicGeographicMapCellPositionFactory.jclinit <- function() {
    if (!BasicGeographicMapCellPositionFactory.jclinitDone) {
        BasicGeographicMapCellPositionFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicGeographicMapCellPositionFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicGeographicMapCellPositionFactory.jinit_1 <- function(this, geographicMapInterface) {
    JObject.jinit_0(this)
    BasicGeographicMapCellPositionFactory.jfields(this)
        this$geographicMapInterface <- geographicMapInterface
        this$geographicMapCellPositionFactoryInterface <- JR.send(this$geographicMapInterface, "jm_getGeographicMapCellPositionFactoryInterface_0")
        this$tiledLayer <- JR.send(this$geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        this$columns <- JR.send(this$tiledLayer, "jm_getColumns_0")
        this$rows <- JR.send(this$tiledLayer, "jm_getRows_0")
        this$geographicMapCellPositionArray <- JR.newArray(NULL, this$rows, this$columns)
        JR.send(this, "jm_init_0")
    invisible(this)
}
BasicGeographicMapCellPositionFactory.jnew_1 <- function(jp1) { this <- JR.newObject(BasicGeographicMapCellPositionFactory.jclass); BasicGeographicMapCellPositionFactory.jinit_1(this, jp1); this }

BasicGeographicMapCellPositionFactory.jvm_init_0 <- function(this) {
        tiledLayer <- this$tiledLayer
        columns <- JR.send(this, "jm_getColumns_0")
        rows <- JR.send(this, "jm_getRows_0")
        width <- JR.send(tiledLayer, "jm_getCellWidth_0")
        height <- JR.send(tiledLayer, "jm_getCellHeight_0")
        {
            column <- 0
            while (column < columns) {
            {
                row <- 0
                while (row < rows) {
                JR.send(this, "jm_createInstance_4", column, row, width, height)
                    row <- JR.i32(row + 1)
                }
            }
                column <- JR.i32(column + 1)
            }
        }
}
JR.defineMethod(BasicGeographicMapCellPositionFactory.jclass, "jm_init_0", BasicGeographicMapCellPositionFactory.jvm_init_0)

BasicGeographicMapCellPositionFactory.jvm_visit_1 <- function(this, geographicMapCelPositionFactoryInitVisitorInterface) {
        tiledLayer <- this$tiledLayer
        columns <- JR.send(this, "jm_getColumns_0")
        rows <- JR.send(this, "jm_getRows_0")
        jcaught1 <- tryCatch({
            cellPosition <- NULL
            {
                column <- 0
                while (column < columns) {
                {
                    row <- 0
                    while (row < rows) {
                    cellPosition <- JR.send(this, "jm_getAt_2", column, row)
                    JR.send(geographicMapCelPositionFactoryInitVisitorInterface, "jm_visit_2", tiledLayer, cellPosition)
                        row <- JR.i32(row + 1)
                    }
                }
                    column <- JR.i32(column + 1)
                }
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonSeps <- CommonSeps.jm_getInstance_0()
            JR.send(this$logUtil, "jm_put_4", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(commonSeps, "BRACKET_OPEN")), "jm_appendint_1", rows), "jm_append_1", JR.get(commonSeps, "BRACKET_CLOSE")), "jm_append_1", JR.get(commonSeps, "BRACKET_OPEN")), "jm_appendint_1", columns), "jm_append_1", JR.get(commonSeps, "BRACKET_CLOSE"))), this, "visit", e)
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(BasicGeographicMapCellPositionFactory.jclass, "jm_visit_1", BasicGeographicMapCellPositionFactory.jvm_visit_1)

BasicGeographicMapCellPositionFactory.jvm_getAt_2 <- function(this, i_column, i_row) {
        return(JR.aget(JR.aget(this$geographicMapCellPositionArray, i_row), i_column))
}
JR.defineMethod(BasicGeographicMapCellPositionFactory.jclass, "jm_getAt_2", BasicGeographicMapCellPositionFactory.jvm_getAt_2)

BasicGeographicMapCellPositionFactory.jvm_getInstance_1 <- function(this, anotherMapGeographicMapCellPosition) {
        return(JR.send(this, "jm_getAt_2", JR.send(anotherMapGeographicMapCellPosition, "jm_getColumn_0"), JR.send(anotherMapGeographicMapCellPosition, "jm_getRow_0")))
}
JR.defineMethod(BasicGeographicMapCellPositionFactory.jclass, "jm_getInstance_1", BasicGeographicMapCellPositionFactory.jvm_getInstance_1)

BasicGeographicMapCellPositionFactory.jvm_createInstance_4 <- function(this, i_column, i_row, width, height) {
        cellPositionCanBeNull <- JR.aget(JR.aget(this$geographicMapCellPositionArray, i_row), i_column)
        if (is.null(cellPositionCanBeNull)) {
            cellPositionCanBeNull <- JR.send(this$geographicMapCellPositionFactoryInterface, "jm_getInstance_7", this$geographicMapInterface, i_column, i_row, this$columns, this$rows, width, height)
            JR.aset(JR.aget(this$geographicMapCellPositionArray, i_row), i_column, cellPositionCanBeNull)
        }
        return(cellPositionCanBeNull)
}
JR.defineMethod(BasicGeographicMapCellPositionFactory.jclass, "jm_createInstance_4", BasicGeographicMapCellPositionFactory.jvm_createInstance_4)

BasicGeographicMapCellPositionFactory.jvm_getColumns_0 <- function(this) {
        return(this$columns)
}
JR.defineMethod(BasicGeographicMapCellPositionFactory.jclass, "jm_getColumns_0", BasicGeographicMapCellPositionFactory.jvm_getColumns_0)

BasicGeographicMapCellPositionFactory.jvm_getRows_0 <- function(this) {
        return(this$rows)
}
JR.defineMethod(BasicGeographicMapCellPositionFactory.jclass, "jm_getRows_0", BasicGeographicMapCellPositionFactory.jvm_getRows_0)



