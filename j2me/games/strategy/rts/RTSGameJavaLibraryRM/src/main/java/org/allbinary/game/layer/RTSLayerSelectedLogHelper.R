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
# package org.allbinary.game.layer

RTSLayerSelectedLogHelper.jclass <- JR.newClass("RTSLayerSelectedLogHelper", function() RTSLayerLogHelper.jclass, function() list(),
    list(logUtil = NULL, commonSeps = NULL, positionStrings = NULL, TRACKTO_TURNTO = NULL), FALSE)
RTSLayerSelectedLogHelper.jcell_instanceC <- NULL
RTSLayerSelectedLogHelper.jclinitDone <- FALSE
RTSLayerSelectedLogHelper.jclinit <- function() {
    if (!RTSLayerSelectedLogHelper.jclinitDone) {
        RTSLayerSelectedLogHelper.jclinitDone <<- TRUE
        RTSLayerSelectedLogHelper.jcell_instanceC <<- RTSLayerSelectedLogHelper.jnew_0()
    }
    invisible(NULL)
}
RTSLayerSelectedLogHelper.jstatic_instanceC <- function() { RTSLayerSelectedLogHelper.jclinit(); RTSLayerSelectedLogHelper.jcell_instanceC }
RTSLayerSelectedLogHelper.jsetstatic_instanceC <- function(jvalue) { RTSLayerSelectedLogHelper.jclinit(); RTSLayerSelectedLogHelper.jcell_instanceC <<- jvalue; invisible(jvalue) }

RTSLayerSelectedLogHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    this$positionStrings <- PositionStrings.jm_getInstance_0()
    this$TRACKTO_TURNTO <- "trackTo:turnTo"
    invisible(NULL)
}
RTSLayerSelectedLogHelper.jinit_0 <- function(this) {
    RTSLayerLogHelper.jinit_0(this)
    RTSLayerSelectedLogHelper.jfields(this)
    invisible(this)
}
RTSLayerSelectedLogHelper.jnew_0 <- function() { this <- JR.newObject(RTSLayerSelectedLogHelper.jclass); RTSLayerSelectedLogHelper.jinit_0(this); this }

RTSLayerSelectedLogHelper.jm_getInstance_0 <- function() {
        return(RTSLayerSelectedLogHelper.jstatic_instanceC())
}

RTSLayerSelectedLogHelper.jvm_setClosestGeographicMapCellHistory_2 <- function(this, associatedAdvancedRTSGameLayer, pathsList) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(pathsList, "jm_size_0"))
        JR.send(stringBuffer, "jm_append_1", " -> ")
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", pathsList))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: setClosestGeographicMapCellHistory")
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_setClosestGeographicMapCellHistory_2", RTSLayerSelectedLogHelper.jvm_setClosestGeographicMapCellHistory_2)

RTSLayerSelectedLogHelper.jvm_trackTo_5 <- function(this, associatedAdvancedRTSGameLayer, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", nextUnvisitedPathGeographicMapCellPosition))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$positionStrings, "DX_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", dx)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$positionStrings, "DY_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", dy)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", reason)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, "selected: trackTo")
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_trackTo_5", RTSLayerSelectedLogHelper.jvm_trackTo_5)

RTSLayerSelectedLogHelper.jvm_turnTo_8 <- function(this, associatedAdvancedRTSGameLayer, dx, dy, angleInfo, angle, movementAngle, evading, targetAngle) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0"))
        JR.send(stringBuffer, "jm_append_1", " steering - ")
        JR.send(stringBuffer, "jm_append_1", JR.get(this$positionStrings, "DX_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", dx)
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$positionStrings, "DY_LABEL"))
        JR.send(stringBuffer, "jm_appendint_1", dy)
        JR.send(stringBuffer, "jm_append_1", " angle: ")
        JR.send(stringBuffer, "jm_appendint_1", angle)
        JR.send(stringBuffer, "jm_append_1", " movementAngle: ")
        JR.send(stringBuffer, "jm_append_1", JR.get(movementAngle, "name"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "FORWARD_SLASH"))
        JR.send(stringBuffer, "jm_appendshort_1", JR.send(movementAngle, "jm_getValue_0"))
        if (!is.null(angleInfo)) {
            angleIncrement <- JR.send(JR.send(angleInfo, "jm_getAngleIncrementInfo_0"), "jm_getAngleIncrement_0")
            JR.send(stringBuffer, "jm_append_1", " angleIncrement: ")
            JR.send(stringBuffer, "jm_appendshort_1", angleIncrement)
        }
        JR.send(stringBuffer, "jm_append_1", " Evading: ")
        JR.send(stringBuffer, "jm_appendboolean_1", evading)
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_turnTo_8", RTSLayerSelectedLogHelper.jvm_turnTo_8)

RTSLayerSelectedLogHelper.jvm_doneMoving_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " steering - done moving 0,0")), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_doneMoving_1", RTSLayerSelectedLogHelper.jvm_doneMoving_1)

RTSLayerSelectedLogHelper.jvm_closeEnough_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " steering - close enough")), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_closeEnough_1", RTSLayerSelectedLogHelper.jvm_closeEnough_1)

RTSLayerSelectedLogHelper.jvm_movingLeft_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " steering - allow movingLeft")), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_movingLeft_1", RTSLayerSelectedLogHelper.jvm_movingLeft_1)

RTSLayerSelectedLogHelper.jvm_movingRight_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " steering - allow movingRight")), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_movingRight_1", RTSLayerSelectedLogHelper.jvm_movingRight_1)

RTSLayerSelectedLogHelper.jvm_movingUp_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " steering - allow movingUp")), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_movingUp_1", RTSLayerSelectedLogHelper.jvm_movingUp_1)

RTSLayerSelectedLogHelper.jvm_movingDown_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " steering - allow movingDown")), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_movingDown_1", RTSLayerSelectedLogHelper.jvm_movingDown_1)

RTSLayerSelectedLogHelper.jvm_currentMoveEnded_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " steering - correct angle, but movement not needed for current deltas so reseting movement angle")), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_currentMoveEnded_1", RTSLayerSelectedLogHelper.jvm_currentMoveEnded_1)

RTSLayerSelectedLogHelper.jvm_evade_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " steering - evade")), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_evade_1", RTSLayerSelectedLogHelper.jvm_evade_1)

RTSLayerSelectedLogHelper.jvm_rotateLeft_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " steering - rotating left")), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_rotateLeft_1", RTSLayerSelectedLogHelper.jvm_rotateLeft_1)

RTSLayerSelectedLogHelper.jvm_rotateRight_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " steering - rotating right")), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_rotateRight_1", RTSLayerSelectedLogHelper.jvm_rotateRight_1)

RTSLayerSelectedLogHelper.jvm_handle_2 <- function(this, associatedAdvancedRTSGameLayer, movementAngle) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " steering - movementAngle: "), "jm_append_1", JR.get(movementAngle, "name")), "jm_append_1", JR.get(this$commonSeps, "FORWARD_SLASH")), "jm_appendshort_1", JR.send(movementAngle, "jm_getValue_0"))), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_handle_2", RTSLayerSelectedLogHelper.jvm_handle_2)

RTSLayerSelectedLogHelper.jvm_noRotation_1 <- function(this, associatedAdvancedRTSGameLayer) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", " steering - Do not rotate")), this, this$TRACKTO_TURNTO)
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_noRotation_1", RTSLayerSelectedLogHelper.jvm_noRotation_1)

RTSLayerSelectedLogHelper.jvm_notOnPath_4 <- function(this, associatedAdvancedRTSGameLayer, geographicMapCellHistory, currentGeographicMapCellPosition, pathList) {
        stringUtil <- StringUtil.jm_getInstance_0()
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(associatedAdvancedRTSGameLayer, "jm_getName_0")), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_appendint_1", JR.send(geographicMapCellHistory, "jm_getTotalVisited_0")), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", JR.send(stringUtil, "jm_toString_1", currentGeographicMapCellPosition)), "jm_append_1", " - trying to move but not on path: "), "jm_append_1", JR.send(stringUtil, "jm_toString_1", pathList))), this, "turnTo")
}
JR.defineMethod(RTSLayerSelectedLogHelper.jclass, "jm_notOnPath_4", RTSLayerSelectedLogHelper.jvm_notOnPath_4)



