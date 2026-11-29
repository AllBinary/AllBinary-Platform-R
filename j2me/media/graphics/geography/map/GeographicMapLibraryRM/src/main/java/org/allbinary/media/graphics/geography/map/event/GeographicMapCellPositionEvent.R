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
# package org.allbinary.media.graphics.geography.map.event

GeographicMapCellPositionEvent.jclass <- JR.newClass("GeographicMapCellPositionEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(geographicMapCellPosition = NULL), FALSE)
GeographicMapCellPositionEvent.jclinitDone <- FALSE
GeographicMapCellPositionEvent.jclinit <- function() {
    if (!GeographicMapCellPositionEvent.jclinitDone) {
        GeographicMapCellPositionEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeographicMapCellPositionEvent.jfields <- function(this) {
    this$geographicMapCellPosition <- JR.get(CellPositionFactory.jm_getInstance_0(), "NONE")
    invisible(NULL)
}

GeographicMapCellPositionEvent.jinit_2 <- function(this, anyType, geographicMapCellPosition) {
        AllBinaryEventObject.jinit_1(this, anyType)
        GeographicMapCellPositionEvent.jfields(this)
        this$geographicMapCellPosition <- geographicMapCellPosition
    invisible(this)
}
GeographicMapCellPositionEvent.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GeographicMapCellPositionEvent.jclass); GeographicMapCellPositionEvent.jinit_2(this, jp1, jp2); this }

GeographicMapCellPositionEvent.jvm_init_1 <- function(this, anyType) {
        JR.send(this, "jm_setSource_1", anyType)
}
JR.defineMethod(GeographicMapCellPositionEvent.jclass, "jm_init_1", GeographicMapCellPositionEvent.jvm_init_1)

GeographicMapCellPositionEvent.jvm_setGeographicMapCellPosition_1 <- function(this, geographicMapCellPosition) {
        this$geographicMapCellPosition <- geographicMapCellPosition
}
JR.defineMethod(GeographicMapCellPositionEvent.jclass, "jm_setGeographicMapCellPosition_1", GeographicMapCellPositionEvent.jvm_setGeographicMapCellPosition_1)

GeographicMapCellPositionEvent.jvm_getGeographicMapCellPosition_0 <- function(this) {
        return(this$geographicMapCellPosition)
}
JR.defineMethod(GeographicMapCellPositionEvent.jclass, "jm_getGeographicMapCellPosition_0", GeographicMapCellPositionEvent.jvm_getGeographicMapCellPosition_0)

GeographicMapCellPositionEvent.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "CellPositionEvent: ")
        JR.send(stringBuffer, "jm_append_1", "\nGeographicMapCellPosition: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", JR.send(this, "jm_getGeographicMapCellPosition_0")))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(GeographicMapCellPositionEvent.jclass, "jm_toString_0", GeographicMapCellPositionEvent.jvm_toString_0)



