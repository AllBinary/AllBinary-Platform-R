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
# package org.allbinary.game.layer

AllBinaryTiledLayer.jclass <- JR.newClass("AllBinaryTiledLayer", function() Layer.jclass, function() list(NamedInterface.jclass, PaintableInterface.jclass),
    list(cellWidth = 0, cellHeight = 0, halfWidth = 0, halfHeight = 0, halfCellWidth = 0, halfCellHeight = 0, dataId = NULL), FALSE)
AllBinaryTiledLayer.jclinitDone <- FALSE
AllBinaryTiledLayer.jclinit <- function() {
    if (!AllBinaryTiledLayer.jclinitDone) {
        AllBinaryTiledLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryTiledLayer.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AllBinaryTiledLayer.jinit_5 <- function(this, dataId, width, height, cellWidth, cellHeight) {
        Layer.jinit_2(this, 0, 0)
        AllBinaryTiledLayer.jfields(this)
        this$dataId <- dataId
        JR.send(this, "jm_setLayerWidth_1", width)
        JR.send(this, "jm_setLayerHeight_1", height)
        JR.sendSuper(AllBinaryTiledLayer.jclass, this, "jm_setPosition_3", 0, 0, 0)
        this$cellWidth <- cellWidth
        this$cellHeight <- cellHeight
        this$halfWidth <- (JR.shr(JR.send(this, "jm_getWidth_0"), 1))
        this$halfHeight <- (JR.shr(JR.send(this, "jm_getHeight_0"), 1))
        this$halfCellWidth <- (JR.shr(cellWidth, 1))
        this$halfCellHeight <- (JR.shr(cellHeight, 1))
    invisible(this)
}
AllBinaryTiledLayer.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(AllBinaryTiledLayer.jclass); AllBinaryTiledLayer.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

AllBinaryTiledLayer.jvm_setCells_1 <- function(this, mapTwoDArray) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "Start: r: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.alength(mapTwoDArray))
        JR.send(stringBuffer, "jm_append_1", " c: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.alength(JR.aget(mapTwoDArray, 0)))
        JR.send(stringBuffer, "jm_append_1", " rows: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getRows_0"))
        JR.send(stringBuffer, "jm_append_1", " columns: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getColumns_0"))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "setCells")
        rows <- JR.send(this, "jm_getRows_0")
        columns <- JR.send(this, "jm_getColumns_0")
        {
            col <- 0
            while (col < columns) {
            {
                row <- 0
                while (row < rows) {
                JR.send(this, "jm_setCell_3", col, row, JR.aget(JR.aget(mapTwoDArray, row), col))
                    row <- JR.i32(row + 1)
                }
            }
                col <- JR.i32(col + 1)
            }
        }
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_setCells_1", AllBinaryTiledLayer.jvm_setCells_1)

AllBinaryTiledLayer.jvm_updateCells_3 <- function(this, mapTwoDArray, fromTileId, toTileId) {
        rows <- JR.send(this, "jm_getRows_0")
        columns <- JR.send(this, "jm_getColumns_0")
        {
            col <- 0
            while (col < columns) {
            {
                row <- 0
                while (row < rows) {
                if (JR.same(fromTileId, JR.aget(JR.aget(mapTwoDArray, row), col))) {
                    JR.aset(JR.aget(mapTwoDArray, row), col, toTileId)
                    JR.send(this, "jm_setCell_3", col, row, JR.aget(JR.aget(mapTwoDArray, row), col))
                }
                    row <- JR.i32(row + 1)
                }
            }
                col <- JR.i32(col + 1)
            }
        }
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_updateCells_3", AllBinaryTiledLayer.jvm_updateCells_3)

AllBinaryTiledLayer.jvm_getName_0 <- function(this) {
        return(JR.className(this))
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getName_0", AllBinaryTiledLayer.jvm_getName_0)

AllBinaryTiledLayer.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_paint_1", AllBinaryTiledLayer.jvm_paint_1)

AllBinaryTiledLayer.jvm_paintThreed_1 <- function(this, graphics) {
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_paintThreed_1", AllBinaryTiledLayer.jvm_paintThreed_1)

AllBinaryTiledLayer.jvm_getX2_0 <- function(this) {
        return(JR.i32(this$x + JR.send(this, "jm_getWidth_0")))
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getX2_0", AllBinaryTiledLayer.jvm_getX2_0)

AllBinaryTiledLayer.jvm_getY2_0 <- function(this) {
        return(JR.i32(this$y + JR.send(this, "jm_getHeight_0")))
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getY2_0", AllBinaryTiledLayer.jvm_getY2_0)

AllBinaryTiledLayer.jvm_getZ2_0 <- function(this) {
        return((JR.i64(this$z + JR.send(this, "jm_getDepth_0"))))
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getZ2_0", AllBinaryTiledLayer.jvm_getZ2_0)

AllBinaryTiledLayer.jvm_getCellWidth_0 <- function(this) {
        return(this$cellWidth)
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getCellWidth_0", AllBinaryTiledLayer.jvm_getCellWidth_0)

AllBinaryTiledLayer.jvm_getCellHeight_0 <- function(this) {
        return(this$cellHeight)
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getCellHeight_0", AllBinaryTiledLayer.jvm_getCellHeight_0)

AllBinaryTiledLayer.jvm_getCell_2 <- function(this, col, row) {
        return(JR.i32(-1))
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getCell_2", AllBinaryTiledLayer.jvm_getCell_2)

AllBinaryTiledLayer.jvm_getColumns_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getColumns_0", AllBinaryTiledLayer.jvm_getColumns_0)

AllBinaryTiledLayer.jvm_getRows_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getRows_0", AllBinaryTiledLayer.jvm_getRows_0)

AllBinaryTiledLayer.jvm_setCell_3 <- function(this, col, row, tileIndex) {
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_setCell_3", AllBinaryTiledLayer.jvm_setCell_3)

AllBinaryTiledLayer.jvm_getHalfWidth_0 <- function(this) {
        return(this$halfWidth)
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getHalfWidth_0", AllBinaryTiledLayer.jvm_getHalfWidth_0)

AllBinaryTiledLayer.jvm_getHalfHeight_0 <- function(this) {
        return(this$halfHeight)
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getHalfHeight_0", AllBinaryTiledLayer.jvm_getHalfHeight_0)

AllBinaryTiledLayer.jvm_getDataId_0 <- function(this) {
        return(this$dataId)
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getDataId_0", AllBinaryTiledLayer.jvm_getDataId_0)

AllBinaryTiledLayer.jvm_getHalfCellWidth_0 <- function(this) {
        return(this$halfCellWidth)
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getHalfCellWidth_0", AllBinaryTiledLayer.jvm_getHalfCellWidth_0)

AllBinaryTiledLayer.jvm_getHalfCellHeight_0 <- function(this) {
        return(this$halfCellHeight)
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getHalfCellHeight_0", AllBinaryTiledLayer.jvm_getHalfCellHeight_0)

AllBinaryTiledLayer.jvm_isOnTileLayer_2 <- function(this, column, row) {
        if (JR.send(this, "jm_getColumns_0") > column && JR.send(this, "jm_getRows_0") > row && row >= 0 && column >= 0) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_isOnTileLayer_2", AllBinaryTiledLayer.jvm_isOnTileLayer_2)

AllBinaryTiledLayer.jvm_getAnimatedTile_1 <- function(this, animationTileIndex) {
        return(animationTileIndex)
}
JR.defineMethod(AllBinaryTiledLayer.jclass, "jm_getAnimatedTile_1", AllBinaryTiledLayer.jvm_getAnimatedTile_1)



