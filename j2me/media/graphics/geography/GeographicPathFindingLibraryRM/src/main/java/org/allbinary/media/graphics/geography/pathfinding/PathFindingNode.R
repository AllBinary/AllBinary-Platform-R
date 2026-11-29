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

PathFindingNode.jclass <- JR.newClass("PathFindingNode", function() JObject.jclass, function() list(),
    list(parent = NULL, geographicMapCellPosition = NULL), FALSE)
PathFindingNode.jclinitDone <- FALSE
PathFindingNode.jclinit <- function() {
    if (!PathFindingNode.jclinitDone) {
        PathFindingNode.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PathFindingNode.jfields <- function(this) {
    this$parent <- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    this$geographicMapCellPosition <- SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION()
    invisible(NULL)
}

PathFindingNode.jinit_2 <- function(this, parent, geographicMapCellPosition) {
    JObject.jinit_0(this)
    PathFindingNode.jfields(this)
        this$parent <- parent
        JR.send(this, "jm_setGeographicMapCellPositionP_1", geographicMapCellPosition)
        if (JR.same(this$geographicMapCellPosition, SimpleGeographicMapCellPositionFactory.jstatic_NULL_GEOGRAPHIC_MAP_CELL_POSITION())) {
            JR.throw(Exception.jnew_1("No GeographicMapCellPosition"))
        }
    invisible(this)
}
PathFindingNode.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PathFindingNode.jclass); PathFindingNode.jinit_2(this, jp1, jp2); this }

PathFindingNode.jvm_getParentP_0 <- function(this) {
        return(this$parent)
}
JR.defineMethod(PathFindingNode.jclass, "jm_getParentP_0", PathFindingNode.jvm_getParentP_0)

PathFindingNode.jvm_setGeographicMapCellPositionP_1 <- function(this, geographicMapCellPosition) {
        this$geographicMapCellPosition <- geographicMapCellPosition
}
JR.defineMethod(PathFindingNode.jclass, "jm_setGeographicMapCellPositionP_1", PathFindingNode.jvm_setGeographicMapCellPositionP_1)

PathFindingNode.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.className(this))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "COLON_SEP"))
        JR.send(stringBuffer, "jm_append_1", " Path: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$geographicMapCellPosition))
        pathFindingNode <- JR.send(this, "jm_getParentP_0")
        while (!is.null(pathFindingNode)) {
            JR.send(stringBuffer, "jm_append_1", JR.toString(JR.get(pathFindingNode, "geographicMapCellPosition")))
            JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE"))
            pathFindingNode <- JR.send(pathFindingNode, "jm_getParentP_0")
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(PathFindingNode.jclass, "jm_toString_0", PathFindingNode.jvm_toString_0)



