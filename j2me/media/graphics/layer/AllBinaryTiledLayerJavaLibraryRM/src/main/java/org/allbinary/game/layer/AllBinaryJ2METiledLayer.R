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

AllBinaryJ2METiledLayer.jclass <- JR.newClass("AllBinaryJ2METiledLayer", function() AllBinaryTiledLayer.jclass, function() list(),
    list(tiledLayerP = NULL, debugColor = 0, font2 = NULL), FALSE)
AllBinaryJ2METiledLayer.jclinitDone <- FALSE
AllBinaryJ2METiledLayer.jclinit <- function() {
    if (!AllBinaryJ2METiledLayer.jclinitDone) {
        AllBinaryJ2METiledLayer.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryJ2METiledLayer.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    this$font2 <- Font.jm_getFont_3(Font.jstatic_FACE_SYSTEM(), Font.jstatic_STYLE_PLAIN(), 4)
    invisible(NULL)
}

AllBinaryJ2METiledLayer.jinit_4 <- function(this, dataId, tiledLayer, mapTwoDArray, debugColor) {
        AllBinaryTiledLayer.jinit_5(this, dataId, JR.send(tiledLayer, "jm_getWidth_0"), JR.send(tiledLayer, "jm_getHeight_0"), JR.send(tiledLayer, "jm_getCellWidth_0"), JR.send(tiledLayer, "jm_getCellHeight_0"))
        AllBinaryJ2METiledLayer.jfields(this)
        this$tiledLayerP <- tiledLayer
        this$debugColor <- debugColor
        JR.send(this, "jm_setCells_1", mapTwoDArray)
    invisible(this)
}
AllBinaryJ2METiledLayer.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(AllBinaryJ2METiledLayer.jclass); AllBinaryJ2METiledLayer.jinit_4(this, jp1, jp2, jp3, jp4); this }

AllBinaryJ2METiledLayer.jvm_paint_1 <- function(this, graphics) {
        JR.send(this$tiledLayerP, "jm_paint_1", graphics)
}
JR.defineMethod(AllBinaryJ2METiledLayer.jclass, "jm_paint_1", AllBinaryJ2METiledLayer.jvm_paint_1)

AllBinaryJ2METiledLayer.jvm_paintDebug_1 <- function(this, graphics) {
        font <- JR.send(graphics, "jm_getFont_0")
        JR.send(graphics, "jm_setFont_1", this$font2)
        JR.send(graphics, "jm_setColor_1", this$debugColor)
        x <- JR.send(this$tiledLayerP, "jm_getX_0")
        y <- JR.send(this$tiledLayerP, "jm_getY_0")
        firstColumn <- 0
        firstRow <- 0
        totalColumns <- JR.send(this$tiledLayerP, "jm_getColumns_0")
        totalRows <- JR.send(this$tiledLayerP, "jm_getRows_0")
        x0 <- x
        tile <- 0
        tileHeight <- JR.send(this$tiledLayerP, "jm_getCellHeight_0")
        tileWidth <- JR.send(this$tiledLayerP, "jm_getCellWidth_0")
        commonSeps <- CommonSeps.jm_getInstance_0()
        stringMaker <- StringMaker.jnew_0()
        {
            rowIndex <- firstRow
            while (rowIndex < totalRows) {
            x <- x0
            {
                columnIndex <- firstColumn
                while (columnIndex < totalColumns) {
                tile <- JR.send(this$tiledLayerP, "jm_getCell_2", columnIndex, rowIndex)
                if (tile < 0) {
                    tile <- JR.send(this$tiledLayerP, "jm_getAnimatedTile_1", tile)
                }
                if (tile == 0) {
                    { columnIndex <- JR.i32(columnIndex + 1); x <- JR.i32(x + (tileWidth)); next }
                }
                tile <- JR.i32(tile - 1)
                JR.send(stringMaker, "jm_delete_2", 0, JR.send(stringMaker, "jm_length_0"))
                JR.send(graphics, "jm_drawString_4", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(stringMaker, "jm_appendint_1", columnIndex), "jm_append_1", JR.get(commonSeps, "COMMA")), "jm_appendint_1", rowIndex), "jm_append_1", JR.get(commonSeps, "COLON")), "jm_appendint_1", tile)), JR.i32(x + 5), JR.i32(y + 10), 0)
                    columnIndex <- JR.i32(columnIndex + 1)
                    x <- JR.i32(x + (tileWidth))
                }
            }
                rowIndex <- JR.i32(rowIndex + 1)
                y <- JR.i32(y + (tileHeight))
            }
        }
        JR.send(graphics, "jm_setFont_1", font)
}
JR.defineMethod(AllBinaryJ2METiledLayer.jclass, "jm_paintDebug_1", AllBinaryJ2METiledLayer.jvm_paintDebug_1)

AllBinaryJ2METiledLayer.jvm_moveDXY_2 <- function(this, dx, dy) {
        JR.send(this$tiledLayerP, "jm_move_2", dx, dy)
        JR.sendSuper(AllBinaryJ2METiledLayer.jclass, this, "jm_moveDXY_2", JR.i32(-dx), JR.i32(-dy))
}
JR.defineMethod(AllBinaryJ2METiledLayer.jclass, "jm_moveDXY_2", AllBinaryJ2METiledLayer.jvm_moveDXY_2)

AllBinaryJ2METiledLayer.jvm_setPosition_3 <- function(this, x, y, z) {
        JR.send(this$tiledLayerP, "jm_setPosition_2", x, y)
        JR.sendSuper(AllBinaryJ2METiledLayer.jclass, this, "jm_setPosition_3", JR.i32(-x), JR.i32(-y), z)
}
JR.defineMethod(AllBinaryJ2METiledLayer.jclass, "jm_setPosition_3", AllBinaryJ2METiledLayer.jvm_setPosition_3)

AllBinaryJ2METiledLayer.jvm_getTiledLayer_0 <- function(this) {
        return(this$tiledLayerP)
}
JR.defineMethod(AllBinaryJ2METiledLayer.jclass, "jm_getTiledLayer_0", AllBinaryJ2METiledLayer.jvm_getTiledLayer_0)

AllBinaryJ2METiledLayer.jvm_getCellWidth_0 <- function(this) {
        return(JR.send(this$tiledLayerP, "jm_getCellWidth_0"))
}
JR.defineMethod(AllBinaryJ2METiledLayer.jclass, "jm_getCellWidth_0", AllBinaryJ2METiledLayer.jvm_getCellWidth_0)

AllBinaryJ2METiledLayer.jvm_getCellHeight_0 <- function(this) {
        return(JR.send(this$tiledLayerP, "jm_getCellHeight_0"))
}
JR.defineMethod(AllBinaryJ2METiledLayer.jclass, "jm_getCellHeight_0", AllBinaryJ2METiledLayer.jvm_getCellHeight_0)

AllBinaryJ2METiledLayer.jvm_getCell_2 <- function(this, col, row) {
        return(JR.send(this$tiledLayerP, "jm_getCell_2", col, row))
}
JR.defineMethod(AllBinaryJ2METiledLayer.jclass, "jm_getCell_2", AllBinaryJ2METiledLayer.jvm_getCell_2)

AllBinaryJ2METiledLayer.jvm_getColumns_0 <- function(this) {
        return(JR.send(this$tiledLayerP, "jm_getColumns_0"))
}
JR.defineMethod(AllBinaryJ2METiledLayer.jclass, "jm_getColumns_0", AllBinaryJ2METiledLayer.jvm_getColumns_0)

AllBinaryJ2METiledLayer.jvm_getRows_0 <- function(this) {
        return(JR.send(this$tiledLayerP, "jm_getRows_0"))
}
JR.defineMethod(AllBinaryJ2METiledLayer.jclass, "jm_getRows_0", AllBinaryJ2METiledLayer.jvm_getRows_0)

AllBinaryJ2METiledLayer.jvm_setCell_3 <- function(this, col, row, index) {
        JR.send(this$tiledLayerP, "jm_setCell_3", col, row, index)
}
JR.defineMethod(AllBinaryJ2METiledLayer.jclass, "jm_setCell_3", AllBinaryJ2METiledLayer.jvm_setCell_3)

AllBinaryJ2METiledLayer.jvm_getAnimatedTile_1 <- function(this, animationTileIndex) {
        return(JR.send(this$tiledLayerP, "jm_getAnimatedTile_1", animationTileIndex))
}
JR.defineMethod(AllBinaryJ2METiledLayer.jclass, "jm_getAnimatedTile_1", AllBinaryJ2METiledLayer.jvm_getAnimatedTile_1)



