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

SimpleGeographicMapCellPositionFactory.jclass <- JR.newClass("SimpleGeographicMapCellPositionFactory", function() JObject.jclass, function() list(GeographicMapCellPositionFactoryInterface.jclass),
    list(), FALSE)
SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION <- NULL
SimpleGeographicMapCellPositionFactory.jclinitDone <- FALSE
SimpleGeographicMapCellPositionFactory.jclinit <- function() {
    if (!SimpleGeographicMapCellPositionFactory.jclinitDone) {
        SimpleGeographicMapCellPositionFactory.jclinitDone <<- TRUE
        SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION <<- GeographicMapCellPosition.jnew_6(JR.i32(-1), JR.i32(-1), JR.i32(-1), JR.i32(-1), JR.i32(-1), JR.i32(-1))
    }
    invisible(NULL)
}
SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION <- function() { SimpleGeographicMapCellPositionFactory.jclinit(); SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION }
SimpleGeographicMapCellPositionFactory.jsetstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION <- function(jvalue) { SimpleGeographicMapCellPositionFactory.jclinit(); SimpleGeographicMapCellPositionFactory.jcell_NULL_GEOGRAPHIC_MAP_CELL_POSITION <<- jvalue; invisible(jvalue) }

SimpleGeographicMapCellPositionFactory.jfields <- function(this) {
    invisible(NULL)
}
SimpleGeographicMapCellPositionFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SimpleGeographicMapCellPositionFactory.jfields(this)
    invisible(this)
}
SimpleGeographicMapCellPositionFactory.jnew_0 <- function() { this <- JR.newObject(SimpleGeographicMapCellPositionFactory.jclass); SimpleGeographicMapCellPositionFactory.jinit_0(this); this }

SimpleGeographicMapCellPositionFactory.jvm_getInstance_7 <- function(this, geographicMapInterface, i_column, i_row, columns, rows, width, height) {
        return(GeographicMapCellPosition.jnew_6(i_column, i_row, columns, rows, width, height))
}
JR.defineMethod(SimpleGeographicMapCellPositionFactory.jclass, "jm_getInstance_7", SimpleGeographicMapCellPositionFactory.jvm_getInstance_7)



