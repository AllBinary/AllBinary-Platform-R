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
# package org.allbinary.game.layer.building

SimulatedBuildingPropertiesFactory.jclass <- JR.newClass("SimulatedBuildingPropertiesFactory", function() BuildingPropertiesFactory.jclass, function() list(),
    list(), FALSE)
SimulatedBuildingPropertiesFactory.jcell_instanceC <- NULL
SimulatedBuildingPropertiesFactory.jclinitDone <- FALSE
SimulatedBuildingPropertiesFactory.jclinit <- function() {
    if (!SimulatedBuildingPropertiesFactory.jclinitDone) {
        SimulatedBuildingPropertiesFactory.jclinitDone <<- TRUE
        SimulatedBuildingPropertiesFactory.jcell_instanceC <<- SimulatedBuildingPropertiesFactory.jnew_0()
    }
    invisible(NULL)
}
SimulatedBuildingPropertiesFactory.jstatic_instanceC <- function() { SimulatedBuildingPropertiesFactory.jclinit(); SimulatedBuildingPropertiesFactory.jcell_instanceC }
SimulatedBuildingPropertiesFactory.jsetstatic_instanceC <- function(jvalue) { SimulatedBuildingPropertiesFactory.jclinit(); SimulatedBuildingPropertiesFactory.jcell_instanceC <<- jvalue; invisible(jvalue) }

SimulatedBuildingPropertiesFactory.jfields <- function(this) {
    invisible(NULL)
}
SimulatedBuildingPropertiesFactory.jinit_0 <- function(this) {
    BuildingPropertiesFactory.jinit_0(this)
    SimulatedBuildingPropertiesFactory.jfields(this)
    invisible(this)
}
SimulatedBuildingPropertiesFactory.jnew_0 <- function() { this <- JR.newObject(SimulatedBuildingPropertiesFactory.jclass); SimulatedBuildingPropertiesFactory.jinit_0(this); this }

SimulatedBuildingPropertiesFactory.jm_getInstance_0 <- function() {
        return(SimulatedBuildingPropertiesFactory.jstatic_instanceC())
}

SimulatedBuildingPropertiesFactory.jvm_getEfficiencyPerLevel_1 <- function(this, buildingLayer) {
        return(0)
}
JR.defineMethod(SimulatedBuildingPropertiesFactory.jclass, "jm_getEfficiencyPerLevel_1", SimulatedBuildingPropertiesFactory.jvm_getEfficiencyPerLevel_1)

SimulatedBuildingPropertiesFactory.jvm_getDamageFloaters_1 <- function(this, buildingLayer) {
        damageFloaters <- DamageFloaters.jm_getInstance_0()
        this$damageFloatersPaintableInterface <- damageFloaters
        return(damageFloaters)
}
JR.defineMethod(SimulatedBuildingPropertiesFactory.jclass, "jm_getDamageFloaters_1", SimulatedBuildingPropertiesFactory.jvm_getDamageFloaters_1)

SimulatedBuildingPropertiesFactory.jvm_getHealthBar_1 <- function(this, buildingLayer) {
        return(NullPaintable.jm_getInstance_0())
}
JR.defineMethod(SimulatedBuildingPropertiesFactory.jclass, "jm_getHealthBar_1", SimulatedBuildingPropertiesFactory.jvm_getHealthBar_1)

SimulatedBuildingPropertiesFactory.jvm_getHashtable_0 <- function(this) {
        return(JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE"))
}
JR.defineMethod(SimulatedBuildingPropertiesFactory.jclass, "jm_getHashtable_0", SimulatedBuildingPropertiesFactory.jvm_getHashtable_0)

SimulatedBuildingPropertiesFactory.jvm_getTrackingEvent_1 <- function(this, buildingLayer) {
        return(TrackingEvent.jnew_1(TrackingEventHandler.jm_getInstance_0()))
}
JR.defineMethod(SimulatedBuildingPropertiesFactory.jclass, "jm_getTrackingEvent_1", SimulatedBuildingPropertiesFactory.jvm_getTrackingEvent_1)



