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
# package org.allbinary.media.graphics.geography.pathfinding

PathFindingNodeCostInfoFactoryBase.jclass <- JR.newClass("PathFindingNodeCostInfoFactoryBase", function() JObject.jclass, function() list(PathFindingNodeCostInfoFactoryBaseInterface.jclass),
    list(), FALSE)
PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE <- NULL
PathFindingNodeCostInfoFactoryBase.jclinitDone <- FALSE
PathFindingNodeCostInfoFactoryBase.jclinit <- function() {
    if (!PathFindingNodeCostInfoFactoryBase.jclinitDone) {
        PathFindingNodeCostInfoFactoryBase.jclinitDone <<- TRUE
        PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE <<- PathFindingNodeCostInfoFactoryBase.jnew_0()
    }
    invisible(NULL)
}
PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE <- function() { PathFindingNodeCostInfoFactoryBase.jclinit(); PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE }
PathFindingNodeCostInfoFactoryBase.jsetstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE <- function(jvalue) { PathFindingNodeCostInfoFactoryBase.jclinit(); PathFindingNodeCostInfoFactoryBase.jcell_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE <<- jvalue; invisible(jvalue) }

PathFindingNodeCostInfoFactoryBase.jfields <- function(this) {
    invisible(NULL)
}
PathFindingNodeCostInfoFactoryBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PathFindingNodeCostInfoFactoryBase.jfields(this)
    invisible(this)
}
PathFindingNodeCostInfoFactoryBase.jnew_0 <- function() { this <- JR.newObject(PathFindingNodeCostInfoFactoryBase.jclass); PathFindingNodeCostInfoFactoryBase.jinit_0(this); this }

PathFindingNodeCostInfoFactoryBase.jvm_create_5 <- function(this, geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition, costFromStart, costToEnd) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PathFindingNodeCostInfoFactoryBase.jclass, "jm_create_5", PathFindingNodeCostInfoFactoryBase.jvm_create_5)

PathFindingNodeCostInfoFactoryBase.jvm_getTotalCost_3 <- function(this, geographicMapInterface, comingFromGeographicMapCellPosition, geographicMapCellPosition) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PathFindingNodeCostInfoFactoryBase.jclass, "jm_getTotalCost_3", PathFindingNodeCostInfoFactoryBase.jvm_getTotalCost_3)



