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

#1.4.2
PathFinderGraphVisitorBase.jclass <- JR.newClass("PathFinderGraphVisitorBase", function() JObject.jclass, function() list(),
    list(), FALSE)
PathFinderGraphVisitorBase.jclinitDone <- FALSE
PathFinderGraphVisitorBase.jclinit <- function() {
    if (!PathFinderGraphVisitorBase.jclinitDone) {
        PathFinderGraphVisitorBase.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PathFinderGraphVisitorBase.jfields <- function(this) {
    invisible(NULL)
}
PathFinderGraphVisitorBase.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PathFinderGraphVisitorBase.jfields(this)
    invisible(this)
}
PathFinderGraphVisitorBase.jnew_0 <- function() { this <- JR.newObject(PathFinderGraphVisitorBase.jclass); PathFinderGraphVisitorBase.jinit_0(this); this }

PathFinderGraphVisitorBase.jvm_visit_3 <- function(this, graph, startPathFindingNodeList, endPathFindingNodeList) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PathFinderGraphVisitorBase.jclass, "jm_visit_3", PathFinderGraphVisitorBase.jvm_visit_3)

PathFinderGraphVisitorBase.jvm_fixPath_3 <- function(this, startPathFindingNodeList, endPathFindingNodeList, pathList) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PathFinderGraphVisitorBase.jclass, "jm_fixPath_3", PathFinderGraphVisitorBase.jvm_fixPath_3)

PathFinderGraphVisitorBase.jvm_isValid_1 <- function(this, graphPath) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PathFinderGraphVisitorBase.jclass, "jm_isValid_1", PathFinderGraphVisitorBase.jvm_isValid_1)

PathFinderGraphVisitorBase.jvm_getInvalidReason_1 <- function(this, graphPath) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(PathFinderGraphVisitorBase.jclass, "jm_getInvalidReason_1", PathFinderGraphVisitorBase.jvm_getInvalidReason_1)



