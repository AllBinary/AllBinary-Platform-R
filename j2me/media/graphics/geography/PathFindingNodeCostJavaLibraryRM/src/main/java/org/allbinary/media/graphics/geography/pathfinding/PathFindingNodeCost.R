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
# package org.allbinary.media.graphics.geography.pathfinding

PathFindingNodeCost.jclass <- JR.newClass("PathFindingNodeCost", function() PathFindingNode.jclass, function() list(Comparable.jclass),
    list(commonSeps = NULL, pathFindingNodeCostInfoP = NULL), FALSE)
PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY <- NULL
PathFindingNodeCost.jclinitDone <- FALSE
PathFindingNodeCost.jclinit <- function() {
    if (!PathFindingNodeCost.jclinitDone) {
        PathFindingNodeCost.jclinitDone <<- TRUE
        PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY <<- JR.newArray(NULL, 0, 0)
    }
    invisible(NULL)
}
PathFindingNodeCost.jstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY <- function() { PathFindingNodeCost.jclinit(); PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY }
PathFindingNodeCost.jsetstatic_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY <- function(jvalue) { PathFindingNodeCost.jclinit(); PathFindingNodeCost.jcell_NULL_PATH_FINDING_NODE_COST_ARRAY_ARRAY <<- jvalue; invisible(jvalue) }

PathFindingNodeCost.jfields <- function(this) {
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

PathFindingNodeCost.jinit_3 <- function(this, parent, geographicMapCellPosition, pathFindingNodeCostInfo) {
        PathFindingNode.jinit_2(this, parent, geographicMapCellPosition)
        PathFindingNodeCost.jfields(this)
        this$pathFindingNodeCostInfoP <- pathFindingNodeCostInfo
        if (is.null(this$geographicMapCellPosition)) {
            JR.throw(Exception.jnew_1("No GeographicMapCellPosition"))
        }
        if (is.null(JR.send(this, "jm_getPathFindingNodeCostInfo_0"))) {
            JR.throw(Exception.jnew_1("No PathFindingNodeCostInfo"))
        }
    invisible(this)
}
PathFindingNodeCost.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(PathFindingNodeCost.jclass); PathFindingNodeCost.jinit_3(this, jp1, jp2, jp3); this }

PathFindingNodeCost.jvm_getPathFindingNodeCostInfo_0 <- function(this) {
        return(this$pathFindingNodeCostInfoP)
}
JR.defineMethod(PathFindingNodeCost.jclass, "jm_getPathFindingNodeCostInfo_0", PathFindingNodeCost.jvm_getPathFindingNodeCostInfo_0)

PathFindingNodeCost.jvm_setPathFindingNodeCostInfo_1 <- function(this, pathFindingNodeCostInfo) {
        this$pathFindingNodeCostInfoP <- pathFindingNodeCostInfo
}
JR.defineMethod(PathFindingNodeCost.jclass, "jm_setPathFindingNodeCostInfo_1", PathFindingNodeCost.jvm_setPathFindingNodeCostInfo_1)

PathFindingNodeCost.jvm_compareTo_1 <- function(this, pathFindingNodeCost) {
        return(JR.send(this$pathFindingNodeCostInfoP, "jm_compareTo_1", JR.get(pathFindingNodeCost, "pathFindingNodeCostInfoP")))
}
JR.defineMethod(PathFindingNodeCost.jclass, "jm_compareTo_1", PathFindingNodeCost.jvm_compareTo_1)

PathFindingNodeCost.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.className(this))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "COLON_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getPathFindingNodeCostInfo_0")))
        JR.send(stringBuffer, "jm_append_1", " Path: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$geographicMapCellPosition))
        pathFindingNode <- this$parent
        while (!is.null(pathFindingNode)) {
            JR.send(stringBuffer, "jm_append_1", JR.toString(JR.get(pathFindingNode, "geographicMapCellPosition")))
            JR.send(stringBuffer, "jm_append_1", JR.get(this$commonSeps, "SPACE"))
            pathFindingNode <- JR.get(pathFindingNode, "parent")
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(PathFindingNodeCost.jclass, "jm_toString_0", PathFindingNodeCost.jvm_toString_0)



