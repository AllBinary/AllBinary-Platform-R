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
# package org.allbinary.game.media.graphics.geography.map.racetrack

#1.4.2
PathFinderGraphHackVisitor.jclass <- JR.newClass("PathFinderGraphHackVisitor", function() BasePathFinderGraphVisitor.jclass, function() list(),
    list(), FALSE)
PathFinderGraphHackVisitor.jclinitDone <- FALSE
PathFinderGraphHackVisitor.jclinit <- function() {
    if (!PathFinderGraphHackVisitor.jclinitDone) {
        PathFinderGraphHackVisitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PathFinderGraphHackVisitor.jfields <- function(this) {
    invisible(NULL)
}

PathFinderGraphHackVisitor.jinit_4 <- function(this, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight) {
        BasePathFinderGraphVisitor.jinit_4(this, geographicMapInterface, edgeMinimum, minPathWeight, maxPathWeight)
        PathFinderGraphHackVisitor.jfields(this)
    invisible(this)
}
PathFinderGraphHackVisitor.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(PathFinderGraphHackVisitor.jclass); PathFinderGraphHackVisitor.jinit_4(this, jp1, jp2, jp3, jp4); this }

PathFinderGraphHackVisitor.jvm_visit_3 <- function(this, graph, startPathFindingNodeList, endPathFindingNodeList) {
        JR.send(this, "jm_fixStart_2", graph, startPathFindingNodeList)
        JR.send(this, "jm_fixEnd_2", graph, endPathFindingNodeList)
        JR.send(this, "jm_fixOverPassEdges_1", graph)
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_visit_3", PathFinderGraphHackVisitor.jvm_visit_3)

PathFinderGraphHackVisitor.jvm_fixStart_2 <- function(this, graph, startPathFindingNodeList) {
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_fixStart_2", PathFinderGraphHackVisitor.jvm_fixStart_2)

PathFinderGraphHackVisitor.jvm_fixEnd_2 <- function(this, graph, endPathFindingNodeList) {
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_fixEnd_2", PathFinderGraphHackVisitor.jvm_fixEnd_2)

PathFinderGraphHackVisitor.jvm_fixOverPassEdges_1 <- function(this, graph) {
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_fixOverPassEdges_1", PathFinderGraphHackVisitor.jvm_fixOverPassEdges_1)

PathFinderGraphHackVisitor.jvm_fixPath_3 <- function(this, startPathFindingNodeList, endPathFindingNodeList, pathList) {
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_fixPath_3", PathFinderGraphHackVisitor.jvm_fixPath_3)

PathFinderGraphHackVisitor.jvm_removeOverPassEdges_1 <- function(this, pathList) {
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_removeOverPassEdges_1", PathFinderGraphHackVisitor.jvm_removeOverPassEdges_1)

PathFinderGraphHackVisitor.jvm_isValid_1 <- function(this, graphPath) {
        return(FALSE)
}
JR.defineMethod(PathFinderGraphHackVisitor.jclass, "jm_isValid_1", PathFinderGraphHackVisitor.jvm_isValid_1)



