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
# package org.allbinary.game.ag.layer.pickup.points

PointsResources.jclass <- JR.newClass("PointsResources", function() JObject.jclass, function() list(),
    list(RESOURCE = NULL, RESOURCE_2 = NULL, RESOURCE_3 = NULL, RESOURCE_4 = NULL), FALSE)
PointsResources.jcell_SINGLETON <- NULL
PointsResources.jclinitDone <- FALSE
PointsResources.jclinit <- function() {
    if (!PointsResources.jclinitDone) {
        PointsResources.jclinitDone <<- TRUE
        PointsResources.jcell_SINGLETON <<- PointsResources.jnew_0()
    }
    invisible(NULL)
}
PointsResources.jstatic_SINGLETON <- function() { PointsResources.jclinit(); PointsResources.jcell_SINGLETON }
PointsResources.jsetstatic_SINGLETON <- function(jvalue) { PointsResources.jclinit(); PointsResources.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

PointsResources.jfields <- function(this) {
    this$RESOURCE <- "points_drop_20_by_20.png"
    this$RESOURCE_2 <- "points_2_drop_20_by_20.png"
    this$RESOURCE_3 <- "points_3_drop_20_by_20.png"
    this$RESOURCE_4 <- "points_4_drop_20_by_20.png"
    invisible(NULL)
}

PointsResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PointsResources.jfields(this)
    invisible(this)
}
PointsResources.jnew_0 <- function() { this <- JR.newObject(PointsResources.jclass); PointsResources.jinit_0(this); this }

PointsResources.jm_getInstance_0 <- function() {
        return(PointsResources.jstatic_SINGLETON())
}



