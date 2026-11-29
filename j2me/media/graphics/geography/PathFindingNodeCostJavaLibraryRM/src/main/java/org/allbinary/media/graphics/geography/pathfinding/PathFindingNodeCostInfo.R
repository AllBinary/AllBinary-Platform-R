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

PathFindingNodeCostInfo.jclass <- JR.newClass("PathFindingNodeCostInfo", function() JObject.jclass, function() list(Comparable.jclass),
    list(pathFindingNodeCostInfoData = NULL, costFromStartP = 0, costToEndP = 0, totalCostP = 0), FALSE)
PathFindingNodeCostInfo.jclinitDone <- FALSE
PathFindingNodeCostInfo.jclinit <- function() {
    if (!PathFindingNodeCostInfo.jclinitDone) {
        PathFindingNodeCostInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PathFindingNodeCostInfo.jfields <- function(this) {
    this$pathFindingNodeCostInfoData <- PathFindingNodeCostInfoData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PathFindingNodeCostInfo.jinit_2 <- function(this, costFromStart, costToGoal) {
    JObject.jinit_0(this)
    PathFindingNodeCostInfo.jfields(this)
        this$costFromStartP <- costFromStart
        this$costToEndP <- costToGoal
        JR.send(this, "jm_setCalculatedTotalCost_0")
    invisible(this)
}
PathFindingNodeCostInfo.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PathFindingNodeCostInfo.jclass); PathFindingNodeCostInfo.jinit_2(this, jp1, jp2); this }

PathFindingNodeCostInfo.jvm_setCostToEnd_1 <- function(this, costToEnd) {
        this$costToEndP <- costToEnd
}
JR.defineMethod(PathFindingNodeCostInfo.jclass, "jm_setCostToEnd_1", PathFindingNodeCostInfo.jvm_setCostToEnd_1)

PathFindingNodeCostInfo.jvm_setTotalCost_1 <- function(this, totalCost) {
        this$totalCostP <- totalCost
}
JR.defineMethod(PathFindingNodeCostInfo.jclass, "jm_setTotalCost_1", PathFindingNodeCostInfo.jvm_setTotalCost_1)

PathFindingNodeCostInfo.jvm_setCalculatedTotalCost_0 <- function(this) {
        this$totalCostP <- JR.i64(this$costFromStartP + this$costToEndP)
        if (this$totalCostP > JR.get(this$pathFindingNodeCostInfoData, "MAX_NODE_COST")) {
            JR.throw(Exception.jnew_1("Max Cost Exceeded"))
        }
}
JR.defineMethod(PathFindingNodeCostInfo.jclass, "jm_setCalculatedTotalCost_0", PathFindingNodeCostInfo.jvm_setCalculatedTotalCost_0)

PathFindingNodeCostInfo.jvm_setCostFromStart_1 <- function(this, cost) {
        this$costFromStartP <- cost
}
JR.defineMethod(PathFindingNodeCostInfo.jclass, "jm_setCostFromStart_1", PathFindingNodeCostInfo.jvm_setCostFromStart_1)

PathFindingNodeCostInfo.jvm_addCostFromStart_1 <- function(this, cost) {
        this$costFromStartP <- JR.i64(this$costFromStartP + (cost))
}
JR.defineMethod(PathFindingNodeCostInfo.jclass, "jm_addCostFromStart_1", PathFindingNodeCostInfo.jvm_addCostFromStart_1)

PathFindingNodeCostInfo.jvm_compareTo_1 <- function(this, pathFindingNodeCostInfo) {
        if (this$totalCostP < JR.get(pathFindingNodeCostInfo, "totalCostP")) {
            return(JR.i32(-1))
        } else if (this$totalCostP > JR.get(pathFindingNodeCostInfo, "totalCostP")) {
            return(1)
        }
        return(0)
}
JR.defineMethod(PathFindingNodeCostInfo.jclass, "jm_compareTo_1", PathFindingNodeCostInfo.jvm_compareTo_1)

PathFindingNodeCostInfo.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.className(this))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "COLON_SEP"))
        JR.send(stringBuffer, "jm_append_1", "CostFromStart: ")
        JR.send(stringBuffer, "jm_appendlong_1", this$costFromStartP)
        JR.send(stringBuffer, "jm_append_1", " CostToEnd: ")
        JR.send(stringBuffer, "jm_appendlong_1", this$costToEndP)
        JR.send(stringBuffer, "jm_append_1", " TotalCost: ")
        JR.send(stringBuffer, "jm_appendlong_1", this$totalCostP)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(PathFindingNodeCostInfo.jclass, "jm_toString_0", PathFindingNodeCostInfo.jvm_toString_0)



