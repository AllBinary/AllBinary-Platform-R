# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

GeographicMapCellPositionAreaBase.jclass <- JR.newClass("GeographicMapCellPositionAreaBase", function() JObject.jclass, function() list(GeographicMapCellPositionAreaInterface.jclass),
    list(), FALSE)
GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE <- NULL
GeographicMapCellPositionAreaBase.jclinitDone <- FALSE
GeographicMapCellPositionAreaBase.jclinit <- function() {
    if (!GeographicMapCellPositionAreaBase.jclinitDone) {
        GeographicMapCellPositionAreaBase.jclinitDone <<- TRUE
        GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE <<- GeographicMapCellPositionAreaBase.jnew_0()
    }
    invisible(NULL)
}
GeographicMapCellPositionAreaBase.jstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE <- function() { GeographicMapCellPositionAreaBase.jclinit(); GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE }
GeographicMapCellPositionAreaBase.jsetstatic_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE <- function(jvalue) { GeographicMapCellPositionAreaBase.jclinit(); GeographicMapCellPositionAreaBase.jcell_NULL_GEOGRPAHIC_MAP_POSITION_AREA_BASE <<- jvalue; invisible(jvalue) }

GeographicMapCellPositionAreaBase.jfields <- function(this) {
    invisible(NULL)
}
GeographicMapCellPositionAreaBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GeographicMapCellPositionAreaBase.jfields(this)
    invisible(this)
}
GeographicMapCellPositionAreaBase.jnew_0 <- function() { this <- JR.newObject(GeographicMapCellPositionAreaBase.jclass); GeographicMapCellPositionAreaBase.jinit_0(this); this }

GeographicMapCellPositionAreaBase.jvm_getNextSurroundingGeographicMapCellPosition_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(GeographicMapCellPositionAreaBase.jclass, "jm_getNextSurroundingGeographicMapCellPosition_0", GeographicMapCellPositionAreaBase.jvm_getNextSurroundingGeographicMapCellPosition_0)

GeographicMapCellPositionAreaBase.jvm_getOccupyingGeographicMapCellPositionList_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(GeographicMapCellPositionAreaBase.jclass, "jm_getOccupyingGeographicMapCellPositionList_0", GeographicMapCellPositionAreaBase.jvm_getOccupyingGeographicMapCellPositionList_0)

GeographicMapCellPositionAreaBase.jvm_getSurroundingGeographicMapCellPositionList_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(GeographicMapCellPositionAreaBase.jclass, "jm_getSurroundingGeographicMapCellPositionList_0", GeographicMapCellPositionAreaBase.jvm_getSurroundingGeographicMapCellPositionList_0)

GeographicMapCellPositionAreaBase.jvm_update_1 <- function(this, geographicMapInterface) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(GeographicMapCellPositionAreaBase.jclass, "jm_update_1", GeographicMapCellPositionAreaBase.jvm_update_1)



