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

RTSLayerLogHelper.jclass <- JR.newClass("RTSLayerLogHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
RTSLayerLogHelper.jcell_instance <- NULL
RTSLayerLogHelper.jclinitDone <- FALSE
RTSLayerLogHelper.jclinit <- function() {
    if (!RTSLayerLogHelper.jclinitDone) {
        RTSLayerLogHelper.jclinitDone <<- TRUE
        RTSLayerLogHelper.jcell_instance <<- RTSLayerLogHelper.jnew_0()
    }
    invisible(NULL)
}
RTSLayerLogHelper.jstatic_instance <- function() { RTSLayerLogHelper.jclinit(); RTSLayerLogHelper.jcell_instance }
RTSLayerLogHelper.jsetstatic_instance <- function(jvalue) { RTSLayerLogHelper.jclinit(); RTSLayerLogHelper.jcell_instance <<- jvalue; invisible(jvalue) }

RTSLayerLogHelper.jfields <- function(this) {
    invisible(NULL)
}
RTSLayerLogHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RTSLayerLogHelper.jfields(this)
    invisible(this)
}
RTSLayerLogHelper.jnew_0 <- function() { this <- JR.newObject(RTSLayerLogHelper.jclass); RTSLayerLogHelper.jinit_0(this); this }

RTSLayerLogHelper.jm_getInstance_0 <- function() {
        return(RTSLayerLogHelper.jstatic_instance())
}

RTSLayerLogHelper.jvm_setClosestGeographicMapCellHistory_2 <- function(this, associatedAdvancedRTSGameLayer, pathsList) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_setClosestGeographicMapCellHistory_2", RTSLayerLogHelper.jvm_setClosestGeographicMapCellHistory_2)

RTSLayerLogHelper.jvm_trackTo_5 <- function(this, associatedAdvancedRTSGameLayer, nextUnvisitedPathGeographicMapCellPosition, dx, dy, reason) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_trackTo_5", RTSLayerLogHelper.jvm_trackTo_5)

RTSLayerLogHelper.jvm_turnTo_8 <- function(this, associatedAdvancedRTSGameLayer, dx, dy, angleInfo, angle, movementAngle, evading, targetAngle) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_turnTo_8", RTSLayerLogHelper.jvm_turnTo_8)

RTSLayerLogHelper.jvm_doneMoving_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_doneMoving_1", RTSLayerLogHelper.jvm_doneMoving_1)

RTSLayerLogHelper.jvm_closeEnough_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_closeEnough_1", RTSLayerLogHelper.jvm_closeEnough_1)

RTSLayerLogHelper.jvm_movingLeft_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_movingLeft_1", RTSLayerLogHelper.jvm_movingLeft_1)

RTSLayerLogHelper.jvm_movingRight_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_movingRight_1", RTSLayerLogHelper.jvm_movingRight_1)

RTSLayerLogHelper.jvm_movingUp_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_movingUp_1", RTSLayerLogHelper.jvm_movingUp_1)

RTSLayerLogHelper.jvm_movingDown_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_movingDown_1", RTSLayerLogHelper.jvm_movingDown_1)

RTSLayerLogHelper.jvm_currentMoveEnded_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_currentMoveEnded_1", RTSLayerLogHelper.jvm_currentMoveEnded_1)

RTSLayerLogHelper.jvm_evade_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_evade_1", RTSLayerLogHelper.jvm_evade_1)

RTSLayerLogHelper.jvm_rotateLeft_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_rotateLeft_1", RTSLayerLogHelper.jvm_rotateLeft_1)

RTSLayerLogHelper.jvm_rotateRight_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_rotateRight_1", RTSLayerLogHelper.jvm_rotateRight_1)

RTSLayerLogHelper.jvm_handle_2 <- function(this, associatedAdvancedRTSGameLayer, movementAngle) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_handle_2", RTSLayerLogHelper.jvm_handle_2)

RTSLayerLogHelper.jvm_noRotation_1 <- function(this, associatedAdvancedRTSGameLayer) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_noRotation_1", RTSLayerLogHelper.jvm_noRotation_1)

RTSLayerLogHelper.jvm_notOnPath_4 <- function(this, associatedAdvancedRTSGameLayer, geographicMapCellHistory, currentGeographicMapCellPosition, pathList) {
}
JR.defineMethod(RTSLayerLogHelper.jclass, "jm_notOnPath_4", RTSLayerLogHelper.jvm_notOnPath_4)



