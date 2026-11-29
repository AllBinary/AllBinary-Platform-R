# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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

AdvancedPlayerOwnedRTSLayers.jclass <- JR.newClass("AdvancedPlayerOwnedRTSLayers", function() PlayerOwnedRTSLayers.jclass, function() list(),
    list(unitsList = NULL, waypointsList = NULL, buildingList = NULL, baseList = NULL, garrisonList = NULL, houseList = NULL, labList = NULL, factoryList = NULL), FALSE)
AdvancedPlayerOwnedRTSLayers.jclinitDone <- FALSE
AdvancedPlayerOwnedRTSLayers.jclinit <- function() {
    if (!AdvancedPlayerOwnedRTSLayers.jclinitDone) {
        AdvancedPlayerOwnedRTSLayers.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvancedPlayerOwnedRTSLayers.jfields <- function(this) {
    this$unitsList <- BasicArrayListD.jnew_0()
    this$waypointsList <- BasicArrayListD.jnew_0()
    this$buildingList <- BasicArrayListD.jnew_0()
    this$baseList <- BasicArrayListD.jnew_0()
    this$garrisonList <- BasicArrayListD.jnew_0()
    this$houseList <- BasicArrayListD.jnew_0()
    this$labList <- BasicArrayListD.jnew_0()
    this$factoryList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
AdvancedPlayerOwnedRTSLayers.jinit_0 <- function(this) {
    PlayerOwnedRTSLayers.jinit_0(this)
    AdvancedPlayerOwnedRTSLayers.jfields(this)
    invisible(this)
}
AdvancedPlayerOwnedRTSLayers.jnew_0 <- function() { this <- JR.newObject(AdvancedPlayerOwnedRTSLayers.jclass); AdvancedPlayerOwnedRTSLayers.jinit_0(this); this }

AdvancedPlayerOwnedRTSLayers.jvm_addUnit_1 <- function(this, rtsLayer) {
        JR.send(this$unitsList, "jm_add_1", rtsLayer)
        JR.send(this$rtsLayerList, "jm_add_1", rtsLayer)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_addUnit_1", AdvancedPlayerOwnedRTSLayers.jvm_addUnit_1)

AdvancedPlayerOwnedRTSLayers.jvm_addWaypoint_1 <- function(this, rtsLayer) {
        JR.send(this$waypointsList, "jm_add_1", rtsLayer)
        JR.send(this$rtsLayerList, "jm_add_1", rtsLayer)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_addWaypoint_1", AdvancedPlayerOwnedRTSLayers.jvm_addWaypoint_1)

AdvancedPlayerOwnedRTSLayers.jvm_addBase_1 <- function(this, rtsLayer) {
        JR.send(this$baseList, "jm_add_1", rtsLayer)
        JR.send(this$buildingList, "jm_add_1", rtsLayer)
        JR.send(this$rtsLayerList, "jm_add_1", rtsLayer)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_addBase_1", AdvancedPlayerOwnedRTSLayers.jvm_addBase_1)

AdvancedPlayerOwnedRTSLayers.jvm_addGarrison_1 <- function(this, rtsLayer) {
        JR.send(this$garrisonList, "jm_add_1", rtsLayer)
        JR.send(this$buildingList, "jm_add_1", rtsLayer)
        JR.send(this$rtsLayerList, "jm_add_1", rtsLayer)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_addGarrison_1", AdvancedPlayerOwnedRTSLayers.jvm_addGarrison_1)

AdvancedPlayerOwnedRTSLayers.jvm_addHouse_1 <- function(this, rtsLayer) {
        JR.send(this$houseList, "jm_add_1", rtsLayer)
        JR.send(this$buildingList, "jm_add_1", rtsLayer)
        JR.send(this$rtsLayerList, "jm_add_1", rtsLayer)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_addHouse_1", AdvancedPlayerOwnedRTSLayers.jvm_addHouse_1)

AdvancedPlayerOwnedRTSLayers.jvm_addLab_1 <- function(this, rtsLayer) {
        JR.send(this$labList, "jm_add_1", rtsLayer)
        JR.send(this$buildingList, "jm_add_1", rtsLayer)
        JR.send(this$rtsLayerList, "jm_add_1", rtsLayer)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_addLab_1", AdvancedPlayerOwnedRTSLayers.jvm_addLab_1)

AdvancedPlayerOwnedRTSLayers.jvm_addFactory_1 <- function(this, rtsLayer) {
        JR.send(this$factoryList, "jm_add_1", rtsLayer)
        JR.send(this$buildingList, "jm_add_1", rtsLayer)
        JR.send(this$rtsLayerList, "jm_add_1", rtsLayer)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_addFactory_1", AdvancedPlayerOwnedRTSLayers.jvm_addFactory_1)

AdvancedPlayerOwnedRTSLayers.jvm_removeUnit_1 <- function(this, gameLayer) {
        JR.send(this$unitsList, "jm_remove_1", gameLayer)
        JR.send(this$rtsLayerList, "jm_remove_1", gameLayer)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_removeUnit_1", AdvancedPlayerOwnedRTSLayers.jvm_removeUnit_1)

AdvancedPlayerOwnedRTSLayers.jvm_removeWaypoint_1 <- function(this, gameLayer) {
        JR.send(this$waypointsList, "jm_remove_1", gameLayer)
        JR.send(this$rtsLayerList, "jm_remove_1", gameLayer)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_removeWaypoint_1", AdvancedPlayerOwnedRTSLayers.jvm_removeWaypoint_1)

AdvancedPlayerOwnedRTSLayers.jvm_getUnitsList_0 <- function(this) {
        return(this$unitsList)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_getUnitsList_0", AdvancedPlayerOwnedRTSLayers.jvm_getUnitsList_0)

AdvancedPlayerOwnedRTSLayers.jvm_getWaypointsList_0 <- function(this) {
        return(this$waypointsList)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_getWaypointsList_0", AdvancedPlayerOwnedRTSLayers.jvm_getWaypointsList_0)

AdvancedPlayerOwnedRTSLayers.jvm_getBaseList_0 <- function(this) {
        return(this$baseList)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_getBaseList_0", AdvancedPlayerOwnedRTSLayers.jvm_getBaseList_0)

AdvancedPlayerOwnedRTSLayers.jvm_getGarrisonList_0 <- function(this) {
        return(this$garrisonList)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_getGarrisonList_0", AdvancedPlayerOwnedRTSLayers.jvm_getGarrisonList_0)

AdvancedPlayerOwnedRTSLayers.jvm_getHouseList_0 <- function(this) {
        return(this$houseList)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_getHouseList_0", AdvancedPlayerOwnedRTSLayers.jvm_getHouseList_0)

AdvancedPlayerOwnedRTSLayers.jvm_getLabList_0 <- function(this) {
        return(this$labList)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_getLabList_0", AdvancedPlayerOwnedRTSLayers.jvm_getLabList_0)

AdvancedPlayerOwnedRTSLayers.jvm_getFactoryList_0 <- function(this) {
        return(this$factoryList)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_getFactoryList_0", AdvancedPlayerOwnedRTSLayers.jvm_getFactoryList_0)

AdvancedPlayerOwnedRTSLayers.jvm_getTotalBuildings_0 <- function(this) {
        return(JR.i32(JR.i32(JR.i32(JR.i32(JR.send(this$baseList, "jm_size_0") + JR.send(this$garrisonList, "jm_size_0")) + JR.send(this$houseList, "jm_size_0")) + JR.send(this$labList, "jm_size_0")) + JR.send(this$factoryList, "jm_size_0")))
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_getTotalBuildings_0", AdvancedPlayerOwnedRTSLayers.jvm_getTotalBuildings_0)

AdvancedPlayerOwnedRTSLayers.jvm_removeBuilding_1 <- function(this, layerInterface) {
        JR.send(this$buildingList, "jm_add_1", layerInterface)
        if (JR.send(JR.send(this, "jm_getBaseList_0"), "jm_remove_1", layerInterface)) {
            JR.send(this$rtsLayerList, "jm_remove_1", layerInterface)
        } else if (JR.send(JR.send(this, "jm_getFactoryList_0"), "jm_remove_1", layerInterface)) {
            JR.send(this$rtsLayerList, "jm_remove_1", layerInterface)
        } else if (JR.send(JR.send(this, "jm_getGarrisonList_0"), "jm_remove_1", layerInterface)) {
            JR.send(this$rtsLayerList, "jm_remove_1", layerInterface)
        } else if (JR.send(JR.send(this, "jm_getLabList_0"), "jm_remove_1", layerInterface)) {
            JR.send(this$rtsLayerList, "jm_remove_1", layerInterface)
        } else if (JR.send(JR.send(this, "jm_getHouseList_0"), "jm_remove_1", layerInterface)) {
            JR.send(this$rtsLayerList, "jm_remove_1", layerInterface)
        }
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_removeBuilding_1", AdvancedPlayerOwnedRTSLayers.jvm_removeBuilding_1)

AdvancedPlayerOwnedRTSLayers.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(AdvancedPlayerOwnedRTSLayers.jclass, this, "jm_toString_0"))
        JR.send(stringBuffer, "jm_append_1", " Bases: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this, "jm_getBaseList_0"), "jm_size_0"))
        JR.send(stringBuffer, "jm_append_1", " Factory: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this, "jm_getFactoryList_0"), "jm_size_0"))
        JR.send(stringBuffer, "jm_append_1", " Garrison: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this, "jm_getGarrisonList_0"), "jm_size_0"))
        JR.send(stringBuffer, "jm_append_1", " Labs: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this, "jm_getLabList_0"), "jm_size_0"))
        JR.send(stringBuffer, "jm_append_1", " Houses: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this, "jm_getHouseList_0"), "jm_size_0"))
        JR.send(stringBuffer, "jm_append_1", " Waypoints: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this, "jm_getWaypointsList_0"), "jm_size_0"))
        JR.send(stringBuffer, "jm_append_1", " Units: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(JR.send(this, "jm_getUnitsList_0"), "jm_size_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_toString_0", AdvancedPlayerOwnedRTSLayers.jvm_toString_0)

AdvancedPlayerOwnedRTSLayers.jvm_getBuildingList_0 <- function(this) {
        return(this$buildingList)
}
JR.defineMethod(AdvancedPlayerOwnedRTSLayers.jclass, "jm_getBuildingList_0", AdvancedPlayerOwnedRTSLayers.jvm_getBuildingList_0)



