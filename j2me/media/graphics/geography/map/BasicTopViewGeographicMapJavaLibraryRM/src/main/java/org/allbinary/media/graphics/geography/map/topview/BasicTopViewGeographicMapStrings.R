# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.graphics.geography.map.topview

BasicTopViewGeographicMapStrings.jclass <- JR.newClass("BasicTopViewGeographicMapStrings", function() JObject.jclass, function() list(),
    list(DEFAULT = NULL, OTHER = NULL, WALL = NULL, OFF_MAP = NULL, FLOOR = NULL, DOOR = NULL, STAIRS_UP = NULL, STAIRS_DOWN = NULL), FALSE)
BasicTopViewGeographicMapStrings.jcell_instance <- NULL
BasicTopViewGeographicMapStrings.jclinitDone <- FALSE
BasicTopViewGeographicMapStrings.jclinit <- function() {
    if (!BasicTopViewGeographicMapStrings.jclinitDone) {
        BasicTopViewGeographicMapStrings.jclinitDone <<- TRUE
        BasicTopViewGeographicMapStrings.jcell_instance <<- BasicTopViewGeographicMapStrings.jnew_0()
    }
    invisible(NULL)
}
BasicTopViewGeographicMapStrings.jstatic_instance <- function() { BasicTopViewGeographicMapStrings.jclinit(); BasicTopViewGeographicMapStrings.jcell_instance }
BasicTopViewGeographicMapStrings.jsetstatic_instance <- function(jvalue) { BasicTopViewGeographicMapStrings.jclinit(); BasicTopViewGeographicMapStrings.jcell_instance <<- jvalue; invisible(jvalue) }

BasicTopViewGeographicMapStrings.jfields <- function(this) {
    this$DEFAULT <- "Default"
    this$OTHER <- "Other"
    this$WALL <- "Wall"
    this$OFF_MAP <- "OffMap"
    this$FLOOR <- "Floor"
    this$DOOR <- "Door"
    this$STAIRS_UP <- "StairsUp"
    this$STAIRS_DOWN <- "StairsDown"
    invisible(NULL)
}
BasicTopViewGeographicMapStrings.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicTopViewGeographicMapStrings.jfields(this)
    invisible(this)
}
BasicTopViewGeographicMapStrings.jnew_0 <- function() { this <- JR.newObject(BasicTopViewGeographicMapStrings.jclass); BasicTopViewGeographicMapStrings.jinit_0(this); this }

BasicTopViewGeographicMapStrings.jm_getInstance_0 <- function() {
        return(BasicTopViewGeographicMapStrings.jstatic_instance())
}



