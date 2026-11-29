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

PathGenerator.jclass <- JR.newClass("PathGenerator", function() JObject.jclass, function() list(PathGeneratorInterface.jclass),
    list(), FALSE)
PathGenerator.jcell_SINGLETON <- NULL
PathGenerator.jclinitDone <- FALSE
PathGenerator.jclinit <- function() {
    if (!PathGenerator.jclinitDone) {
        PathGenerator.jclinitDone <<- TRUE
        PathGenerator.jcell_SINGLETON <<- PathGenerator.jnew_0()
    }
    invisible(NULL)
}
PathGenerator.jstatic_SINGLETON <- function() { PathGenerator.jclinit(); PathGenerator.jcell_SINGLETON }
PathGenerator.jsetstatic_SINGLETON <- function(jvalue) { PathGenerator.jclinit(); PathGenerator.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

PathGenerator.jfields <- function(this) {
    invisible(NULL)
}

PathGenerator.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PathGenerator.jfields(this)
    invisible(this)
}
PathGenerator.jnew_0 <- function() { this <- JR.newObject(PathGenerator.jclass); PathGenerator.jinit_0(this); this }

PathGenerator.jm_getInstance_0 <- function() {
        return(PathGenerator.jstatic_SINGLETON())
}

PathGenerator.jvm_init_2 <- function(this, geographicMapInterface, totalPaths) {
}
JR.defineMethod(PathGenerator.jclass, "jm_init_2", PathGenerator.jvm_init_2)

PathGenerator.jvm_getInstanceNoCache_3 <- function(this, geographicMapInterface, pathFindingInfo, totalPaths) {
        geographicMapCellPositionBasicArrayList <- JR.send(this, "jm_create_3", geographicMapInterface, pathFindingInfo, totalPaths)
        return(geographicMapCellPositionBasicArrayList)
}
JR.defineMethod(PathGenerator.jclass, "jm_getInstanceNoCache_3", PathGenerator.jvm_getInstanceNoCache_3)

PathGenerator.jvm_createList_4 <- function(this, geographicMapInterface, geographicMapCellHistory, pathFindingInfo, totalPaths) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PathGenerator.jclass, "jm_createList_4", PathGenerator.jvm_createList_4)

PathGenerator.jvm_create_3 <- function(this, geographicMapInterface, pathFindingInfo, totalPaths) {
        startPathFindingNodeList <- JR.send(pathFindingInfo, "jm_getStartPathFindingNodeList_0")
        endPathFindingNodeList <- JR.send(pathFindingInfo, "jm_getEndPathFindingNodeList_0")
        geographicPathFinderInterface <- JR.send(pathFindingInfo, "jm_getPathFinder_0")
        geographicMapCellPositionBasicArrayList <- JR.send(geographicPathFinderInterface, "jm_searchTotalPath_3", startPathFindingNodeList, endPathFindingNodeList, totalPaths)
        return(geographicMapCellPositionBasicArrayList)
}
JR.defineMethod(PathGenerator.jclass, "jm_create_3", PathGenerator.jvm_create_3)

PathGenerator.jvm_createN_4 <- function(this, geographicMapInterface, pathFindingInfo, totalPaths, multipassState) {
        startPathFindingNodeList <- JR.send(pathFindingInfo, "jm_getStartPathFindingNodeList_0")
        endPathFindingNodeList <- JR.send(pathFindingInfo, "jm_getEndPathFindingNodeList_0")
        geographicPathFinderInterface <- JR.send(pathFindingInfo, "jm_getPathFinder_0")
        geographicMapCellPositionBasicArrayList <- JR.send(geographicPathFinderInterface, "jm_searchTotalPathN_4", startPathFindingNodeList, endPathFindingNodeList, totalPaths, multipassState)
        return(geographicMapCellPositionBasicArrayList)
}
JR.defineMethod(PathGenerator.jclass, "jm_createN_4", PathGenerator.jvm_createN_4)

PathGenerator.jvm_isValid_2 <- function(this, pathList, geographicMapCellHistory) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PathGenerator.jclass, "jm_isValid_2", PathGenerator.jvm_isValid_2)



