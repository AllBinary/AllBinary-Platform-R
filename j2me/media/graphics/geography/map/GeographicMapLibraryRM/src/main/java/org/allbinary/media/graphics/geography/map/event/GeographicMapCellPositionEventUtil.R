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

GeographicMapCellPositionEventUtil.jclass <- JR.newClass("GeographicMapCellPositionEventUtil", function() JObject.jclass, function() list(),
    list(geographicMapCellPositionEvent = NULL, geographicMapCellPositionEventHandler = NULL), FALSE)
GeographicMapCellPositionEventUtil.jclinitDone <- FALSE
GeographicMapCellPositionEventUtil.jclinit <- function() {
    if (!GeographicMapCellPositionEventUtil.jclinitDone) {
        GeographicMapCellPositionEventUtil.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeographicMapCellPositionEventUtil.jfields <- function(this) {
    invisible(NULL)
    this$geographicMapCellPositionEventHandler <- GeographicMapCellPositionEventHandler.jm_getInstance_0()
    invisible(NULL)
}

GeographicMapCellPositionEventUtil.jinit_1 <- function(this, anyType) {
    JObject.jinit_0(this)
    GeographicMapCellPositionEventUtil.jfields(this)
        this$geographicMapCellPositionEvent <- GeographicMapCellPositionEvent.jnew_2(anyType, JR.get(CellPositionFactory.jm_getInstance_0(), "NONE"))
    invisible(this)
}
GeographicMapCellPositionEventUtil.jnew_1 <- function(jp1) { this <- JR.newObject(GeographicMapCellPositionEventUtil.jclass); GeographicMapCellPositionEventUtil.jinit_1(this, jp1); this }

GeographicMapCellPositionEventUtil.jvm_update_1 <- function(this, geographicMapCellPositionTracking) {
        JR.send(this$geographicMapCellPositionEvent, "jm_setGeographicMapCellPosition_1", JR.send(geographicMapCellPositionTracking, "jm_getCurrentGeographicMapCellPosition_0"))
        JR.send(this$geographicMapCellPositionEventHandler, "jm_fireEvent_1", this$geographicMapCellPositionEvent)
}
JR.defineMethod(GeographicMapCellPositionEventUtil.jclass, "jm_update_1", GeographicMapCellPositionEventUtil.jvm_update_1)

GeographicMapCellPositionEventUtil.jvm_remove_1 <- function(this, geographicMapCellPositionTracking) {
        JR.send(this$geographicMapCellPositionEvent, "jm_setGeographicMapCellPosition_1", JR.send(geographicMapCellPositionTracking, "jm_getCurrentGeographicMapCellPosition_0"))
        JR.send(this$geographicMapCellPositionEventHandler, "jm_fireRemoveEvent_1", this$geographicMapCellPositionEvent)
}
JR.defineMethod(GeographicMapCellPositionEventUtil.jclass, "jm_remove_1", GeographicMapCellPositionEventUtil.jvm_remove_1)



