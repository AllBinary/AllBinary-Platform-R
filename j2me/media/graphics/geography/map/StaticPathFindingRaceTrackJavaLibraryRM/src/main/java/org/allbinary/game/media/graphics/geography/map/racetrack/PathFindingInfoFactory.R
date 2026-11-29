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

PathFindingInfoFactory.jclass <- JR.newClass("PathFindingInfoFactory", function() BasePathFindingInfoFactory.jclass, function() list(),
    list(), FALSE)
PathFindingInfoFactory.jcell_instance <- NULL
PathFindingInfoFactory.jclinitDone <- FALSE
PathFindingInfoFactory.jclinit <- function() {
    if (!PathFindingInfoFactory.jclinitDone) {
        PathFindingInfoFactory.jclinitDone <<- TRUE
        PathFindingInfoFactory.jcell_instance <<- PathFindingInfoFactory.jnew_0()
    }
    invisible(NULL)
}
PathFindingInfoFactory.jstatic_instance <- function() { PathFindingInfoFactory.jclinit(); PathFindingInfoFactory.jcell_instance }
PathFindingInfoFactory.jsetstatic_instance <- function(jvalue) { PathFindingInfoFactory.jclinit(); PathFindingInfoFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PathFindingInfoFactory.jfields <- function(this) {
    invisible(NULL)
}

PathFindingInfoFactory.jinit_0 <- function(this) {
    BasePathFindingInfoFactory.jinit_0(this)
    PathFindingInfoFactory.jfields(this)
    invisible(this)
}
PathFindingInfoFactory.jnew_0 <- function() { this <- JR.newObject(PathFindingInfoFactory.jclass); PathFindingInfoFactory.jinit_0(this); this }

PathFindingInfoFactory.jm_getInstance_0 <- function() {
        return(PathFindingInfoFactory.jstatic_instance())
}

PathFindingInfoFactory.jvm_getInstancePathFindingInfo_2 <- function(this, geographicMapInterface, graphArray) {
        commonStrings <- CommonStrings.jm_getInstance_0()
        PreLogUtil.jm_put_3(JR.get(commonStrings, "START"), this, JR.get(commonStrings, "GET_INSTANCE"))
        pathFindingInfo <- PathFindingInfo.jnew_3(PathFindingNodeCostInfoFactoryBase.jnew_0(), BasicArrayListS.jnew_1(1), BasicArrayListS.jnew_1(1))
        JR.send(RaceTrackRoadsGeographicMapCellHistoryFactory.jm_getInstance_0(), "jm_init_0")
        JR.send(this, "jm_init_3", geographicMapInterface, pathFindingInfo, graphArray)
        return(pathFindingInfo)
}
JR.defineMethod(PathFindingInfoFactory.jclass, "jm_getInstancePathFindingInfo_2", PathFindingInfoFactory.jvm_getInstancePathFindingInfo_2)



