# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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

MultiGeographicMapBehavior.jclass <- JR.newClass("MultiGeographicMapBehavior", function() JObject.jclass, function() list(),
    list(), FALSE)
MultiGeographicMapBehavior.jclinitDone <- FALSE
MultiGeographicMapBehavior.jclinit <- function() {
    if (!MultiGeographicMapBehavior.jclinitDone) {
        MultiGeographicMapBehavior.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MultiGeographicMapBehavior.jfields <- function(this) {
    invisible(NULL)
}
MultiGeographicMapBehavior.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MultiGeographicMapBehavior.jfields(this)
    invisible(this)
}
MultiGeographicMapBehavior.jnew_0 <- function() { this <- JR.newObject(MultiGeographicMapBehavior.jclass); MultiGeographicMapBehavior.jinit_0(this); this }

MultiGeographicMapBehavior.jvm_getCellTypeAt_3 <- function(this, geographicMapInterfaceArray, geographicMapCellTypeArray, geographicMapCellPosition) {
        size <- JR.alength(geographicMapInterfaceArray)
        cellType <- GeographicMapCellType.jstatic_NULL_GEOGRAPHIC_MAP_CELL_TYPE()
        {
            index <- size
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            cellType <- JR.send(JR.aget(geographicMapInterfaceArray, index), "jm_getCellTypeAt_1", geographicMapCellPosition)
            JR.aset(geographicMapCellTypeArray, index, cellType)
            }
        }
        return(geographicMapCellTypeArray)
}
JR.defineMethod(MultiGeographicMapBehavior.jclass, "jm_getCellTypeAt_3", MultiGeographicMapBehavior.jvm_getCellTypeAt_3)



