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

PathFindingInfo.jclass <- JR.newClass("PathFindingInfo", function() JObject.jclass, function() list(PathFindingInfoInterface.jclass),
    list(pathFinder = NULL, startPathFindingNodeList = NULL, endPathFindingNodeList = NULL, pathFindingNodeCostInfoFactoryInterface = NULL), FALSE)
PathFindingInfo.jcell_NULL_PATH_FINDING_INFO <- NULL
PathFindingInfo.jclinitDone <- FALSE
PathFindingInfo.jclinit <- function() {
    if (!PathFindingInfo.jclinitDone) {
        PathFindingInfo.jclinitDone <<- TRUE
        PathFindingInfo.jcell_NULL_PATH_FINDING_INFO <<- PathFindingInfo.jnew_3(PathFindingNodeCostInfoFactoryBase.jstatic_NULL_PATH_FINDING_NODE_COST_INFO_FACTORY_BASE(), JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"), JR.send(BasicArrayListUtil.jm_getInstance_0(), "jm_getImmutableInstance_0"))
    }
    invisible(NULL)
}
PathFindingInfo.jstatic_NULL_PATH_FINDING_INFO <- function() { PathFindingInfo.jclinit(); PathFindingInfo.jcell_NULL_PATH_FINDING_INFO }
PathFindingInfo.jsetstatic_NULL_PATH_FINDING_INFO <- function(jvalue) { PathFindingInfo.jclinit(); PathFindingInfo.jcell_NULL_PATH_FINDING_INFO <<- jvalue; invisible(jvalue) }

PathFindingInfo.jfields <- function(this) {
    this$pathFinder <- GeographicPathFinderBase.jstatic_NULL_GEOGRAPHIC_PATH_FINDER_BASE()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PathFindingInfo.jinit_3 <- function(this, pathFindingNodeCostInfoFactoryInterface, startPathFindingNodeList, endPathFindingNodeList) {
    JObject.jinit_0(this)
    PathFindingInfo.jfields(this)
        this$pathFindingNodeCostInfoFactoryInterface <- pathFindingNodeCostInfoFactoryInterface
        this$startPathFindingNodeList <- startPathFindingNodeList
        this$endPathFindingNodeList <- endPathFindingNodeList
    invisible(this)
}
PathFindingInfo.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(PathFindingInfo.jclass); PathFindingInfo.jinit_3(this, jp1, jp2, jp3); this }

PathFindingInfo.jvm_getStartPathFindingNodeList_0 <- function(this) {
        return(this$startPathFindingNodeList)
}
JR.defineMethod(PathFindingInfo.jclass, "jm_getStartPathFindingNodeList_0", PathFindingInfo.jvm_getStartPathFindingNodeList_0)

PathFindingInfo.jvm_getEndPathFindingNodeList_0 <- function(this) {
        return(this$endPathFindingNodeList)
}
JR.defineMethod(PathFindingInfo.jclass, "jm_getEndPathFindingNodeList_0", PathFindingInfo.jvm_getEndPathFindingNodeList_0)

PathFindingInfo.jvm_getPathFinder_0 <- function(this) {
        return(this$pathFinder)
}
JR.defineMethod(PathFindingInfo.jclass, "jm_getPathFinder_0", PathFindingInfo.jvm_getPathFinder_0)

PathFindingInfo.jvm_addStartPathFindingNode_1 <- function(this, startPathFindingNode) {
        JR.send(this$startPathFindingNodeList, "jm_add_1", startPathFindingNode)
}
JR.defineMethod(PathFindingInfo.jclass, "jm_addStartPathFindingNode_1", PathFindingInfo.jvm_addStartPathFindingNode_1)

PathFindingInfo.jvm_addEndPathFindingNode_1 <- function(this, endPathFindingNode) {
        JR.send(this$endPathFindingNodeList, "jm_add_1", endPathFindingNode)
}
JR.defineMethod(PathFindingInfo.jclass, "jm_addEndPathFindingNode_1", PathFindingInfo.jvm_addEndPathFindingNode_1)

PathFindingInfo.jvm_setPathFinder_1 <- function(this, pathFinder) {
        this$pathFinder <- pathFinder
}
JR.defineMethod(PathFindingInfo.jclass, "jm_setPathFinder_1", PathFindingInfo.jvm_setPathFinder_1)

PathFindingInfo.jvm_getPathFindingNodeCostInfoFactoryInterface_0 <- function(this) {
        return(this$pathFindingNodeCostInfoFactoryInterface)
}
JR.defineMethod(PathFindingInfo.jclass, "jm_getPathFindingNodeCostInfoFactoryInterface_0", PathFindingInfo.jvm_getPathFindingNodeCostInfoFactoryInterface_0)



