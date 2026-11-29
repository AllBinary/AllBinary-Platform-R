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

TiledLayerUtil.jclass <- JR.newClass("TiledLayerUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
TiledLayerUtil.jcell_instance <- NULL
TiledLayerUtil.jclinitDone <- FALSE
TiledLayerUtil.jclinit <- function() {
    if (!TiledLayerUtil.jclinitDone) {
        TiledLayerUtil.jclinitDone <<- TRUE
        TiledLayerUtil.jcell_instance <<- TiledLayerUtil.jnew_0()
    }
    invisible(NULL)
}
TiledLayerUtil.jstatic_instance <- function() { TiledLayerUtil.jclinit(); TiledLayerUtil.jcell_instance }
TiledLayerUtil.jsetstatic_instance <- function(jvalue) { TiledLayerUtil.jclinit(); TiledLayerUtil.jcell_instance <<- jvalue; invisible(jvalue) }

TiledLayerUtil.jfields <- function(this) {
    invisible(NULL)
}
TiledLayerUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TiledLayerUtil.jfields(this)
    invisible(this)
}
TiledLayerUtil.jnew_0 <- function() { this <- JR.newObject(TiledLayerUtil.jclass); TiledLayerUtil.jinit_0(this); this }

TiledLayerUtil.jm_getInstance_0 <- function() {
        return(TiledLayerUtil.jstatic_instance())
}

TiledLayerUtil.jvm_keepOnBorderdMapX_4 <- function(this, terrainTiledLayer, x, width, mapBorderBufferWidth) {
        newX <- x
        maxRight <- JR.i32(JR.i32(JR.send(terrainTiledLayer, "jm_getWidth_0") - width) - mapBorderBufferWidth)
        if (JR.i32(x + width) > maxRight) {
            newX <- maxRight
        }
        if (x < mapBorderBufferWidth) {
            newX <- mapBorderBufferWidth
        }
        return(newX)
}
JR.defineMethod(TiledLayerUtil.jclass, "jm_keepOnBorderdMapX_4", TiledLayerUtil.jvm_keepOnBorderdMapX_4)

TiledLayerUtil.jvm_keepOnBorderdMapY_4 <- function(this, terrainTiledLayer, y, height, mapBorderBufferHeight) {
        newY <- y
        maxBottom <- JR.i32(JR.i32(JR.send(terrainTiledLayer, "jm_getHeight_0") - height) - mapBorderBufferHeight)
        if (JR.i32(y + height) > maxBottom) {
            newY <- maxBottom
        }
        if (y < mapBorderBufferHeight) {
            newY <- mapBorderBufferHeight
        }
        return(newY)
}
JR.defineMethod(TiledLayerUtil.jclass, "jm_keepOnBorderdMapY_4", TiledLayerUtil.jvm_keepOnBorderdMapY_4)

TiledLayerUtil.jvm_keepOnMapX_3 <- function(this, terrainTiledLayer, x, width) {
        newX <- x
        maxRight <- JR.i32(JR.send(terrainTiledLayer, "jm_getWidth_0") - width)
        if (x >= maxRight) {
            newX <- maxRight
        }
        if (x < 0) {
            newX <- 0
        }
        return(newX)
}
JR.defineMethod(TiledLayerUtil.jclass, "jm_keepOnMapX_3", TiledLayerUtil.jvm_keepOnMapX_3)

TiledLayerUtil.jvm_keepOnMapY_3 <- function(this, terrainTiledLayer, y, height) {
        newY <- y
        maxBottom <- JR.i32(JR.send(terrainTiledLayer, "jm_getHeight_0") - height)
        if (y >= maxBottom) {
            newY <- maxBottom
        }
        if (y < 0) {
            newY <- 0
        }
        return(newY)
}
JR.defineMethod(TiledLayerUtil.jclass, "jm_keepOnMapY_3", TiledLayerUtil.jvm_keepOnMapY_3)



