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

CachingGeographicMapCellPositionFactory.jclass <- JR.newClass("CachingGeographicMapCellPositionFactory", function() BasicGeographicMapCellPositionFactory.jclass, function() list(),
    list(), FALSE)
CachingGeographicMapCellPositionFactory.jclinitDone <- FALSE
CachingGeographicMapCellPositionFactory.jclinit <- function() {
    if (!CachingGeographicMapCellPositionFactory.jclinitDone) {
        CachingGeographicMapCellPositionFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CachingGeographicMapCellPositionFactory.jfields <- function(this) {
    invisible(NULL)
}

CachingGeographicMapCellPositionFactory.jinit_1 <- function(this, geographicMapInterface) {
        BasicGeographicMapCellPositionFactory.jinit_1(this, geographicMapInterface)
        CachingGeographicMapCellPositionFactory.jfields(this)
    invisible(this)
}
CachingGeographicMapCellPositionFactory.jnew_1 <- function(jp1) { this <- JR.newObject(CachingGeographicMapCellPositionFactory.jclass); CachingGeographicMapCellPositionFactory.jinit_1(this, jp1); this }

CachingGeographicMapCellPositionFactory.jvm_createInstance_4 <- function(this, i_column, i_row, width, height) {
        hashtable <- GeographicMapCellPositionFactory.jm_getHashtable_0()
        cellPositionKey <- CellPosition.jm_toStringColRow_2(i_column, i_row)
        cellPositionCanBeNull <- JR.send(hashtable, "jm_get_1", cellPositionKey)
        if (is.null(cellPositionCanBeNull)) {
            cellPositionCanBeNull <- JR.send(this$geographicMapCellPositionFactoryInterface, "jm_getInstance_7", this$geographicMapInterface, i_column, i_row, JR.send(this, "jm_getColumns_0"), JR.send(this, "jm_getRows_0"), width, height)
            JR.aset(JR.aget(this$geographicMapCellPositionArray, i_row), i_column, cellPositionCanBeNull)
            JR.send(hashtable, "jm_put_2", cellPositionKey, cellPositionCanBeNull)
        }
        return(cellPositionCanBeNull)
}
JR.defineMethod(CachingGeographicMapCellPositionFactory.jclass, "jm_createInstance_4", CachingGeographicMapCellPositionFactory.jvm_createInstance_4)



