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

RTSLayer2SelectedLogHelper.jclass <- JR.newClass("RTSLayer2SelectedLogHelper", function() RTSLayer2LogHelper.jclass, function() list(),
    list(logUtil = NULL, TRACK_TO_FIRE_OR_MOVE = NULL, BUILDING_CHASE = NULL), FALSE)
RTSLayer2SelectedLogHelper.jcell_instanceC <- NULL
RTSLayer2SelectedLogHelper.jclinitDone <- FALSE
RTSLayer2SelectedLogHelper.jclinit <- function() {
    if (!RTSLayer2SelectedLogHelper.jclinitDone) {
        RTSLayer2SelectedLogHelper.jclinitDone <<- TRUE
        RTSLayer2SelectedLogHelper.jcell_instanceC <<- RTSLayer2SelectedLogHelper.jnew_0()
    }
    invisible(NULL)
}
RTSLayer2SelectedLogHelper.jstatic_instanceC <- function() { RTSLayer2SelectedLogHelper.jclinit(); RTSLayer2SelectedLogHelper.jcell_instanceC }
RTSLayer2SelectedLogHelper.jsetstatic_instanceC <- function(jvalue) { RTSLayer2SelectedLogHelper.jclinit(); RTSLayer2SelectedLogHelper.jcell_instanceC <<- jvalue; invisible(jvalue) }

RTSLayer2SelectedLogHelper.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$TRACK_TO_FIRE_OR_MOVE <- "trackTo:fireOrMove"
    this$BUILDING_CHASE <- "buildingChase"
    invisible(NULL)
}
RTSLayer2SelectedLogHelper.jinit_0 <- function(this) {
    RTSLayer2LogHelper.jinit_0(this)
    RTSLayer2SelectedLogHelper.jfields(this)
    invisible(this)
}
RTSLayer2SelectedLogHelper.jnew_0 <- function() { this <- JR.newObject(RTSLayer2SelectedLogHelper.jclass); RTSLayer2SelectedLogHelper.jinit_0(this); this }

RTSLayer2SelectedLogHelper.jm_getInstance_0 <- function() {
        return(RTSLayer2SelectedLogHelper.jstatic_instanceC())
}

RTSLayer2SelectedLogHelper.jvm_steeringUp_1 <- function(this, pathFindingLayerInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(pathFindingLayerInterface, "jm_getName_0")), "jm_append_1", " steering - Up")), this, this$TRACK_TO_FIRE_OR_MOVE)
}
JR.defineMethod(RTSLayer2SelectedLogHelper.jclass, "jm_steeringUp_1", RTSLayer2SelectedLogHelper.jvm_steeringUp_1)

RTSLayer2SelectedLogHelper.jvm_steeringFireOrStop_1 <- function(this, pathFindingLayerInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(pathFindingLayerInterface, "jm_getName_0")), "jm_append_1", " steering - Fire/All Stop")), this, this$TRACK_TO_FIRE_OR_MOVE)
}
JR.defineMethod(RTSLayer2SelectedLogHelper.jclass, "jm_steeringFireOrStop_1", RTSLayer2SelectedLogHelper.jvm_steeringFireOrStop_1)

RTSLayer2SelectedLogHelper.jvm_buildingAbove_1 <- function(this, pathFindingLayerInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(pathFindingLayerInterface, "jm_getName_0")), "jm_append_1", " Building Above")), this, this$BUILDING_CHASE)
}
JR.defineMethod(RTSLayer2SelectedLogHelper.jclass, "jm_buildingAbove_1", RTSLayer2SelectedLogHelper.jvm_buildingAbove_1)

RTSLayer2SelectedLogHelper.jvm_buildingChaseLeft_2 <- function(this, pathFindingLayerInterface, angle) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(pathFindingLayerInterface, "jm_getName_0")), "jm_append_1", " steering - Going Left: "), "jm_appendint_1", angle)), this, this$BUILDING_CHASE)
}
JR.defineMethod(RTSLayer2SelectedLogHelper.jclass, "jm_buildingChaseLeft_2", RTSLayer2SelectedLogHelper.jvm_buildingChaseLeft_2)

RTSLayer2SelectedLogHelper.jvm_buildingChaseRight_2 <- function(this, pathFindingLayerInterface, angle) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(pathFindingLayerInterface, "jm_getName_0")), "jm_append_1", " steering - Going Right: "), "jm_appendint_1", angle)), this, this$BUILDING_CHASE)
}
JR.defineMethod(RTSLayer2SelectedLogHelper.jclass, "jm_buildingChaseRight_2", RTSLayer2SelectedLogHelper.jvm_buildingChaseRight_2)

RTSLayer2SelectedLogHelper.jvm_buildingDown_1 <- function(this, pathFindingLayerInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(pathFindingLayerInterface, "jm_getName_0")), "jm_append_1", " Building Below")), this, this$BUILDING_CHASE)
}
JR.defineMethod(RTSLayer2SelectedLogHelper.jclass, "jm_buildingDown_1", RTSLayer2SelectedLogHelper.jvm_buildingDown_1)

RTSLayer2SelectedLogHelper.jvm_buildingChaseDown_2 <- function(this, pathFindingLayerInterface, angle) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(pathFindingLayerInterface, "jm_getName_0")), "jm_append_1", " steering - Going Down: "), "jm_appendint_1", angle)), this, this$BUILDING_CHASE)
}
JR.defineMethod(RTSLayer2SelectedLogHelper.jclass, "jm_buildingChaseDown_2", RTSLayer2SelectedLogHelper.jvm_buildingChaseDown_2)

RTSLayer2SelectedLogHelper.jvm_buildingChaseUp_2 <- function(this, pathFindingLayerInterface, angle) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(pathFindingLayerInterface, "jm_getName_0")), "jm_append_1", " steering - Going Up: "), "jm_appendint_1", angle)), this, this$BUILDING_CHASE)
}
JR.defineMethod(RTSLayer2SelectedLogHelper.jclass, "jm_buildingChaseUp_2", RTSLayer2SelectedLogHelper.jvm_buildingChaseUp_2)

RTSLayer2SelectedLogHelper.jvm_buildingLeft_1 <- function(this, pathFindingLayerInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(pathFindingLayerInterface, "jm_getName_0")), "jm_append_1", " Building Left")), this, this$BUILDING_CHASE)
}
JR.defineMethod(RTSLayer2SelectedLogHelper.jclass, "jm_buildingLeft_1", RTSLayer2SelectedLogHelper.jvm_buildingLeft_1)

RTSLayer2SelectedLogHelper.jvm_buildingRight_1 <- function(this, pathFindingLayerInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(pathFindingLayerInterface, "jm_getName_0")), "jm_append_1", " Building Right")), this, this$BUILDING_CHASE)
}
JR.defineMethod(RTSLayer2SelectedLogHelper.jclass, "jm_buildingRight_1", RTSLayer2SelectedLogHelper.jvm_buildingRight_1)



