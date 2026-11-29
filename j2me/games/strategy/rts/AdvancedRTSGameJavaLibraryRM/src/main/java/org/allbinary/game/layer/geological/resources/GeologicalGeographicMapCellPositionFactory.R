# 
# AllBinary Open License Version 1 
# Copyright (c) 2002 AllBinary 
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
# package org.allbinary.game.layer.geological.resources

GeologicalGeographicMapCellPositionFactory.jclass <- JR.newClass("GeologicalGeographicMapCellPositionFactory", function() JObject.jclass, function() list(GeographicMapCellPositionFactoryInterface.jclass),
    list(resourcePerMapCellType = NULL), FALSE)
GeologicalGeographicMapCellPositionFactory.jclinitDone <- FALSE
GeologicalGeographicMapCellPositionFactory.jclinit <- function() {
    if (!GeologicalGeographicMapCellPositionFactory.jclinitDone) {
        GeologicalGeographicMapCellPositionFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeologicalGeographicMapCellPositionFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

GeologicalGeographicMapCellPositionFactory.jinit_1 <- function(this, resourcePerMapCellType) {
    JObject.jinit_0(this)
    GeologicalGeographicMapCellPositionFactory.jfields(this)
        this$resourcePerMapCellType <- resourcePerMapCellType
    invisible(this)
}
GeologicalGeographicMapCellPositionFactory.jnew_1 <- function(jp1) { this <- JR.newObject(GeologicalGeographicMapCellPositionFactory.jclass); GeologicalGeographicMapCellPositionFactory.jinit_1(this, jp1); this }

GeologicalGeographicMapCellPositionFactory.jvm_getInstance_7 <- function(this, geographicMapInterface, i_column, i_row, columns, rows, width, height) {
        tiledLayer <- JR.send(geographicMapInterface, "jm_getAllBinaryTiledLayer_0")
        resources <- JR.i32(JR.aget(this$resourcePerMapCellType, JR.send(tiledLayer, "jm_getCell_2", i_column, i_row)) + JR.send(MyRandomFactory.jm_getInstance_0(), "jm_getAbsoluteNextInt_1", 1000))
        return(GeologicalGeographicMapCellPosition.jnew_7(i_column, i_row, columns, rows, width, height, GeologicalResource.jnew_1(resources)))
}
JR.defineMethod(GeologicalGeographicMapCellPositionFactory.jclass, "jm_getInstance_7", GeologicalGeographicMapCellPositionFactory.jvm_getInstance_7)



