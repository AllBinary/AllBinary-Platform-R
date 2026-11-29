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
# package org.allbinary.game.layer.waypoint

WaypointSelectedLogHelper.jclass <- JR.newClass("WaypointSelectedLogHelper", function() WaypointLogHelper.jclass, function() list(),
    list(logUtil = NULL, commonSeps = NULL, stringUtil = NULL), FALSE)
WaypointSelectedLogHelper.jcell_instanceC <- NULL
WaypointSelectedLogHelper.jclinitDone <- FALSE
WaypointSelectedLogHelper.jclinit <- function() {
    if (!WaypointSelectedLogHelper.jclinitDone) {
        WaypointSelectedLogHelper.jclinitDone <<- TRUE
        WaypointSelectedLogHelper.jcell_instanceC <<- WaypointSelectedLogHelper.jnew_0()
    }
    invisible(NULL)
}
WaypointSelectedLogHelper.jstatic_instanceC <- function() { WaypointSelectedLogHelper.jclinit(); WaypointSelectedLogHelper.jcell_instanceC }
WaypointSelectedLogHelper.jsetstatic_instanceC <- function(jvalue) { WaypointSelectedLogHelper.jclinit(); WaypointSelectedLogHelper.jcell_instanceC <<- jvalue; invisible(jvalue) }

WaypointSelectedLogHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$stringUtil <- StringUtil.jm_getInstance_0()
    invisible(NULL)
}
WaypointSelectedLogHelper.jinit_0 <- function(this) {
    WaypointLogHelper.jinit_0(this)
    WaypointSelectedLogHelper.jfields(this)
    invisible(this)
}
WaypointSelectedLogHelper.jnew_0 <- function() { this <- JR.newObject(WaypointSelectedLogHelper.jclass); WaypointSelectedLogHelper.jinit_0(this); this }

WaypointSelectedLogHelper.jm_getInstance_0 <- function() {
        return(WaypointSelectedLogHelper.jstatic_instanceC())
}

WaypointSelectedLogHelper.jvm_onWaypointEvent_2 <- function(this, associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " onWaypointEvent: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(advancedRTSGameLayer, "jm_getName_0"))
        if (!is.null(JR.send(advancedRTSGameLayer, "jm_getParentLayer_0"))) {
            JR.send(stringBuffer, "jm_append_1", " With Parent: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(advancedRTSGameLayer, "jm_getParentLayer_0"), "jm_getName_0"))
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "onWaypointEvent")
}
JR.defineMethod(WaypointSelectedLogHelper.jclass, "jm_onWaypointEvent_2", WaypointSelectedLogHelper.jvm_onWaypointEvent_2)

WaypointSelectedLogHelper.jvm_addWaypointFromBuilding_2 <- function(this, associatedAdvancedRTSGameLayer, advancedRTSGameLayer) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " Adding Waypoint: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(advancedRTSGameLayer, "jm_getName_0"))
        if (!is.null(JR.send(advancedRTSGameLayer, "jm_getParentLayer_0"))) {
            JR.send(stringBuffer, "jm_append_1", " With Parent: ")
            JR.send(stringBuffer, "jm_append_1", JR.send(JR.send(advancedRTSGameLayer, "jm_getParentLayer_0"), "jm_getName_0"))
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: onWaypointEvent")
}
JR.defineMethod(WaypointSelectedLogHelper.jclass, "jm_addWaypointFromBuilding_2", WaypointSelectedLogHelper.jvm_addWaypointFromBuilding_2)

WaypointSelectedLogHelper.jvm_addWaypointFromBuildingList_3 <- function(this, associatedAdvancedRTSGameLayer, advancedRTSGameLayer, list) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " Waypoints: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", list))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: onWaypointEvent")
}
JR.defineMethod(WaypointSelectedLogHelper.jclass, "jm_addWaypointFromBuildingList_3", WaypointSelectedLogHelper.jvm_addWaypointFromBuildingList_3)

WaypointSelectedLogHelper.jvm_insertWaypoint_4 <- function(this, associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", waypointName)
        JR.send(stringBuffer, "jm_append_1", " Insert: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(rtsLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " for Waypoint: ")
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: insertWaypoint")
}
JR.defineMethod(WaypointSelectedLogHelper.jclass, "jm_insertWaypoint_4", WaypointSelectedLogHelper.jvm_insertWaypoint_4)

WaypointSelectedLogHelper.jvm_insertWaypointList_5 <- function(this, associatedAdvancedRTSGameLayer, index, rtsLayer, waypointName, list) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", waypointName)
        JR.send(stringBuffer, "jm_append_1", " Insert: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(rtsLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " Waypoints: ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", list))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: insertWaypoint")
}
JR.defineMethod(WaypointSelectedLogHelper.jclass, "jm_insertWaypointList_5", WaypointSelectedLogHelper.jvm_insertWaypointList_5)

WaypointSelectedLogHelper.jvm_setRandomGeographicMapCellHistoryList_2 <- function(this, associatedAdvancedRTSGameLayer, pathsList) {
        size <- JR.send(pathsList, "jm_size_0")
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START"))
        JR.send(stringBuffer, "jm_appendint_1", size)
        JR.send(stringBuffer, "jm_append_1", " -> ")
        JR.send(stringBuffer, "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", pathsList))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: setRandomGeographicMapCellHistory")
}
JR.defineMethod(WaypointSelectedLogHelper.jclass, "jm_setRandomGeographicMapCellHistoryList_2", WaypointSelectedLogHelper.jvm_setRandomGeographicMapCellHistoryList_2)

WaypointSelectedLogHelper.jvm_moveAwayFromBuilding_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " Trying to move away from building")), this, "selected: moveAwayFromBuilding")
}
JR.defineMethod(WaypointSelectedLogHelper.jclass, "jm_moveAwayFromBuilding_1", WaypointSelectedLogHelper.jvm_moveAwayFromBuilding_1)

WaypointSelectedLogHelper.jvm_needToMove_2 <- function(this, associatedAdvancedRTSGameLayer, unitWaypointBehavior) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", JR.send(unitWaypointBehavior, "jm_getMovementLogicAsString_0"))), this, "needToMove")
}
JR.defineMethod(WaypointSelectedLogHelper.jclass, "jm_needToMove_2", WaypointSelectedLogHelper.jvm_needToMove_2)

WaypointSelectedLogHelper.jvm_setRandomGeographicMapCellHistory_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " pathsList is null")), this, "setRandomGeographicMapCellHistory")
}
JR.defineMethod(WaypointSelectedLogHelper.jclass, "jm_setRandomGeographicMapCellHistory_1", WaypointSelectedLogHelper.jvm_setRandomGeographicMapCellHistory_1)

WaypointSelectedLogHelper.jvm_setCurrentPathGeographicMapCellPosition_3 <- function(this, associatedAdvancedRTSGameLayer, existingCurrentPathGeographicMapCellPosition, currentPathGeographicMapCellPosition) {
        if (is.null(existingCurrentPathGeographicMapCellPosition)) {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " currentPathGeographicMapCellPosition: "), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", currentPathGeographicMapCellPosition))), this, "setCurrentPathGeographicMapCellPosition")
        }
}
JR.defineMethod(WaypointSelectedLogHelper.jclass, "jm_setCurrentPathGeographicMapCellPosition_3", WaypointSelectedLogHelper.jvm_setCurrentPathGeographicMapCellPosition_3)

WaypointSelectedLogHelper.jvm_setNextUnvisitedPathGeographicMapCellPosition_3 <- function(this, associatedAdvancedRTSGameLayer, existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition) {
        if (!JR.same(existingNextUnvisitedPathGeographicMapCellPosition, nextUnvisitedPathGeographicMapCellPosition)) {
            JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " nextUnvisitedPathGeographicMapCellPosition: "), "jm_append_1", JR.send(this$stringUtil, "jm_toString_1", nextUnvisitedPathGeographicMapCellPosition))), this, "setNextUnvisitedPathGeographicMapCellPosition")
        }
}
JR.defineMethod(WaypointSelectedLogHelper.jclass, "jm_setNextUnvisitedPathGeographicMapCellPosition_3", WaypointSelectedLogHelper.jvm_setNextUnvisitedPathGeographicMapCellPosition_3)



