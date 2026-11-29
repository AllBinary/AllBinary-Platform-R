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

PathFinderGraphHackVisitorFactory.jclass <- JR.newClass("PathFinderGraphHackVisitorFactory", function() PathFinderGraphVisitorFactoryBase.jclass, function() list(),
    list(edgeMinimum = 0, minPathWeight = 0, maxPathWeight = 0), FALSE)
PathFinderGraphHackVisitorFactory.jclinitDone <- FALSE
PathFinderGraphHackVisitorFactory.jclinit <- function() {
    if (!PathFinderGraphHackVisitorFactory.jclinitDone) {
        PathFinderGraphHackVisitorFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PathFinderGraphHackVisitorFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PathFinderGraphHackVisitorFactory.jinit_3 <- function(this, edgeMinimum, minPathWeight, maxPathWeight) {
    PathFinderGraphVisitorFactoryBase.jinit_0(this)
    PathFinderGraphHackVisitorFactory.jfields(this)
        this$edgeMinimum <- edgeMinimum
        this$minPathWeight <- minPathWeight
        this$maxPathWeight <- maxPathWeight
    invisible(this)
}
PathFinderGraphHackVisitorFactory.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(PathFinderGraphHackVisitorFactory.jclass); PathFinderGraphHackVisitorFactory.jinit_3(this, jp1, jp2, jp3); this }

PathFinderGraphHackVisitorFactory.jvm_getInstance_1 <- function(this, geographicMapInterface) {
        return(PathFinderGraphHackVisitor.jnew_4(geographicMapInterface, this$edgeMinimum, this$minPathWeight, this$maxPathWeight))
}
JR.defineMethod(PathFinderGraphHackVisitorFactory.jclass, "jm_getInstance_1", PathFinderGraphHackVisitorFactory.jvm_getInstance_1)



