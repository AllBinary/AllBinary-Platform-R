# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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

GeographicMapCellPositionArea.jclass <- JR.newClass("GeographicMapCellPositionArea", function() GeographicMapCellPositionAreaBase.jclass, function() list(),
    list(cellPositionsUtil = NULL, layerCoveringCellPositionsUtil = NULL, reusableOccupyingGeographicMapCellPositionList = NULL, reusableSurroundingGeographicMapCellPositionList = NULL, surroundingCircularIndexUtil = NULL, layerInterface = NULL, LIST = NULL, occupyingGeographicMapCellPositionList = NULL, surroundingGeographicMapCellPositionList = NULL), FALSE)
GeographicMapCellPositionArea.jclinitDone <- FALSE
GeographicMapCellPositionArea.jclinit <- function() {
    if (!GeographicMapCellPositionArea.jclinitDone) {
        GeographicMapCellPositionArea.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GeographicMapCellPositionArea.jfields <- function(this) {
    this$cellPositionsUtil <- CellPositionsUtil.jm_getInstance_0()
    this$layerCoveringCellPositionsUtil <- LayerCoveringCellPositionsUtil.jm_getInstance_0()
    this$reusableOccupyingGeographicMapCellPositionList <- BasicArrayListS.jnew_1(4)
    this$reusableSurroundingGeographicMapCellPositionList <- BasicArrayListS.jnew_1(12)
    this$surroundingCircularIndexUtil <- CircularIndexUtil.jm_createInstance_1(0)
    invisible(NULL)
    this$LIST <- JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0")
    this$occupyingGeographicMapCellPositionList <- this$LIST
    this$surroundingGeographicMapCellPositionList <- this$LIST
    invisible(NULL)
}

GeographicMapCellPositionArea.jinit_1 <- function(this, layerInterface) {
    GeographicMapCellPositionAreaBase.jinit_0(this)
    GeographicMapCellPositionArea.jfields(this)
        this$layerInterface <- layerInterface
    invisible(this)
}
GeographicMapCellPositionArea.jnew_1 <- function(jp1) { this <- JR.newObject(GeographicMapCellPositionArea.jclass); GeographicMapCellPositionArea.jinit_1(this, jp1); this }

GeographicMapCellPositionArea.jvm_update_1 <- function(this, geographicMapInterface) {
        this$occupyingGeographicMapCellPositionList <- JR.send(this$layerCoveringCellPositionsUtil, "jm_getAllXY_5", geographicMapInterface, this$layerInterface, JR.send(this$layerInterface, "jm_getXP_0"), JR.send(this$layerInterface, "jm_getYP_0"), this$reusableOccupyingGeographicMapCellPositionList)
        this$surroundingGeographicMapCellPositionList <- JR.send(this$cellPositionsUtil, "jm_getAllSurrounding_3", geographicMapInterface, this$occupyingGeographicMapCellPositionList, this$reusableSurroundingGeographicMapCellPositionList)
        JR.send(this$surroundingCircularIndexUtil, "jm_setSize_1", JR.send(this$surroundingGeographicMapCellPositionList, "jm_size_0"))
}
JR.defineMethod(GeographicMapCellPositionArea.jclass, "jm_update_1", GeographicMapCellPositionArea.jvm_update_1)

GeographicMapCellPositionArea.jvm_getOccupyingGeographicMapCellPositionList_0 <- function(this) {
        return(this$occupyingGeographicMapCellPositionList)
}
JR.defineMethod(GeographicMapCellPositionArea.jclass, "jm_getOccupyingGeographicMapCellPositionList_0", GeographicMapCellPositionArea.jvm_getOccupyingGeographicMapCellPositionList_0)

GeographicMapCellPositionArea.jvm_getSurroundingGeographicMapCellPositionList_0 <- function(this) {
        return(this$surroundingGeographicMapCellPositionList)
}
JR.defineMethod(GeographicMapCellPositionArea.jclass, "jm_getSurroundingGeographicMapCellPositionList_0", GeographicMapCellPositionArea.jvm_getSurroundingGeographicMapCellPositionList_0)

GeographicMapCellPositionArea.jvm_getNextSurroundingGeographicMapCellPosition_0 <- function(this) {
        geographicMapCellPosition <- JR.send(this$surroundingGeographicMapCellPositionList, "jm_get_1", JR.send(this$surroundingCircularIndexUtil, "jm_getIndex_0"))
        JR.send(this$surroundingCircularIndexUtil, "jm_next_0")
        return(geographicMapCellPosition)
}
JR.defineMethod(GeographicMapCellPositionArea.jclass, "jm_getNextSurroundingGeographicMapCellPosition_0", GeographicMapCellPositionArea.jvm_getNextSurroundingGeographicMapCellPosition_0)



