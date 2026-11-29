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

RTSLayer2LogHelper.jclass <- JR.newClass("RTSLayer2LogHelper", function() JObject.jclass, function() list(),
    list(), FALSE)
RTSLayer2LogHelper.jcell_instance <- NULL
RTSLayer2LogHelper.jclinitDone <- FALSE
RTSLayer2LogHelper.jclinit <- function() {
    if (!RTSLayer2LogHelper.jclinitDone) {
        RTSLayer2LogHelper.jclinitDone <<- TRUE
        RTSLayer2LogHelper.jcell_instance <<- RTSLayer2LogHelper.jnew_0()
    }
    invisible(NULL)
}
RTSLayer2LogHelper.jstatic_instance <- function() { RTSLayer2LogHelper.jclinit(); RTSLayer2LogHelper.jcell_instance }
RTSLayer2LogHelper.jsetstatic_instance <- function(jvalue) { RTSLayer2LogHelper.jclinit(); RTSLayer2LogHelper.jcell_instance <<- jvalue; invisible(jvalue) }

RTSLayer2LogHelper.jfields <- function(this) {
    invisible(NULL)
}
RTSLayer2LogHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RTSLayer2LogHelper.jfields(this)
    invisible(this)
}
RTSLayer2LogHelper.jnew_0 <- function() { this <- JR.newObject(RTSLayer2LogHelper.jclass); RTSLayer2LogHelper.jinit_0(this); this }

RTSLayer2LogHelper.jm_getInstance_0 <- function() {
        return(RTSLayer2LogHelper.jstatic_instance())
}

RTSLayer2LogHelper.jvm_steeringUp_1 <- function(this, pathFindingLayerInterface) {
}
JR.defineMethod(RTSLayer2LogHelper.jclass, "jm_steeringUp_1", RTSLayer2LogHelper.jvm_steeringUp_1)

RTSLayer2LogHelper.jvm_steeringFireOrStop_1 <- function(this, pathFindingLayerInterface) {
}
JR.defineMethod(RTSLayer2LogHelper.jclass, "jm_steeringFireOrStop_1", RTSLayer2LogHelper.jvm_steeringFireOrStop_1)

RTSLayer2LogHelper.jvm_buildingAbove_1 <- function(this, pathFindingLayerInterface) {
}
JR.defineMethod(RTSLayer2LogHelper.jclass, "jm_buildingAbove_1", RTSLayer2LogHelper.jvm_buildingAbove_1)

RTSLayer2LogHelper.jvm_buildingChaseLeft_2 <- function(this, pathFindingLayerInterface, angle) {
}
JR.defineMethod(RTSLayer2LogHelper.jclass, "jm_buildingChaseLeft_2", RTSLayer2LogHelper.jvm_buildingChaseLeft_2)

RTSLayer2LogHelper.jvm_buildingChaseRight_2 <- function(this, pathFindingLayerInterface, angle) {
}
JR.defineMethod(RTSLayer2LogHelper.jclass, "jm_buildingChaseRight_2", RTSLayer2LogHelper.jvm_buildingChaseRight_2)

RTSLayer2LogHelper.jvm_buildingDown_1 <- function(this, pathFindingLayerInterface) {
}
JR.defineMethod(RTSLayer2LogHelper.jclass, "jm_buildingDown_1", RTSLayer2LogHelper.jvm_buildingDown_1)

RTSLayer2LogHelper.jvm_buildingChaseDown_2 <- function(this, pathFindingLayerInterface, angle) {
}
JR.defineMethod(RTSLayer2LogHelper.jclass, "jm_buildingChaseDown_2", RTSLayer2LogHelper.jvm_buildingChaseDown_2)

RTSLayer2LogHelper.jvm_buildingChaseUp_2 <- function(this, pathFindingLayerInterface, angle) {
}
JR.defineMethod(RTSLayer2LogHelper.jclass, "jm_buildingChaseUp_2", RTSLayer2LogHelper.jvm_buildingChaseUp_2)

RTSLayer2LogHelper.jvm_buildingLeft_0 <- function(this) {
}
JR.defineMethod(RTSLayer2LogHelper.jclass, "jm_buildingLeft_0", RTSLayer2LogHelper.jvm_buildingLeft_0)

RTSLayer2LogHelper.jvm_buildingRight_0 <- function(this) {
}
JR.defineMethod(RTSLayer2LogHelper.jclass, "jm_buildingRight_0", RTSLayer2LogHelper.jvm_buildingRight_0)



