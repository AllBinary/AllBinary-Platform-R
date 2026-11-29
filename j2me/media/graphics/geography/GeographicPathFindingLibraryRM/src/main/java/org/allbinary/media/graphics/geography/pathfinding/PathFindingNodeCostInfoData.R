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
# package org.allbinary.media.graphics.geography.pathfinding

PathFindingNodeCostInfoData.jclass <- JR.newClass("PathFindingNodeCostInfoData", function() JObject.jclass, function() list(),
    list(MAX_TOTAL_COST = 0, MAX_NODE_COST = 0), FALSE)
PathFindingNodeCostInfoData.jcell_instance <- NULL
PathFindingNodeCostInfoData.jclinitDone <- FALSE
PathFindingNodeCostInfoData.jclinit <- function() {
    if (!PathFindingNodeCostInfoData.jclinitDone) {
        PathFindingNodeCostInfoData.jclinitDone <<- TRUE
        PathFindingNodeCostInfoData.jcell_instance <<- PathFindingNodeCostInfoData.jnew_0()
    }
    invisible(NULL)
}
PathFindingNodeCostInfoData.jstatic_instance <- function() { PathFindingNodeCostInfoData.jclinit(); PathFindingNodeCostInfoData.jcell_instance }
PathFindingNodeCostInfoData.jsetstatic_instance <- function(jvalue) { PathFindingNodeCostInfoData.jclinit(); PathFindingNodeCostInfoData.jcell_instance <<- jvalue; invisible(jvalue) }

PathFindingNodeCostInfoData.jfields <- function(this) {
    this$MAX_TOTAL_COST <- Integer.jstatic_MAX_VALUE()
    this$MAX_NODE_COST <- JR.idiv(Integer.jstatic_MAX_VALUE(), 10000)
    invisible(NULL)
}

PathFindingNodeCostInfoData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PathFindingNodeCostInfoData.jfields(this)
    invisible(this)
}
PathFindingNodeCostInfoData.jnew_0 <- function() { this <- JR.newObject(PathFindingNodeCostInfoData.jclass); PathFindingNodeCostInfoData.jinit_0(this); this }

PathFindingNodeCostInfoData.jm_getInstance_0 <- function() {
        return(PathFindingNodeCostInfoData.jstatic_instance())
}



