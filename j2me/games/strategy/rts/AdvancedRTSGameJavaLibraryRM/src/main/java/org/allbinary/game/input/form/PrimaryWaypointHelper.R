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
# package org.allbinary.game.input.form

PrimaryWaypointHelper.jclass <- JR.newClass("PrimaryWaypointHelper", function() JObject.jclass, function() list(),
    list(waypointLayer = NULL), FALSE)
PrimaryWaypointHelper.jcell_instance <- NULL
PrimaryWaypointHelper.jclinitDone <- FALSE
PrimaryWaypointHelper.jclinit <- function() {
    if (!PrimaryWaypointHelper.jclinitDone) {
        PrimaryWaypointHelper.jclinitDone <<- TRUE
        PrimaryWaypointHelper.jcell_instance <<- PrimaryWaypointHelper.jnew_0()
    }
    invisible(NULL)
}
PrimaryWaypointHelper.jstatic_instance <- function() { PrimaryWaypointHelper.jclinit(); PrimaryWaypointHelper.jcell_instance }
PrimaryWaypointHelper.jsetstatic_instance <- function(jvalue) { PrimaryWaypointHelper.jclinit(); PrimaryWaypointHelper.jcell_instance <<- jvalue; invisible(jvalue) }

PrimaryWaypointHelper.jfields <- function(this) {
    this$waypointLayer <- NullPathFindingLayer.jstatic_NULL_PATH_FINDING_LAYER()
    invisible(NULL)
}

PrimaryWaypointHelper.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PrimaryWaypointHelper.jfields(this)
    invisible(this)
}
PrimaryWaypointHelper.jnew_0 <- function() { this <- JR.newObject(PrimaryWaypointHelper.jclass); PrimaryWaypointHelper.jinit_0(this); this }

PrimaryWaypointHelper.jm_getInstance_0 <- function() {
        return(PrimaryWaypointHelper.jstatic_instance())
}

PrimaryWaypointHelper.jvm_getWaypointLayer_0 <- function(this) {
        return(this$waypointLayer)
}
JR.defineMethod(PrimaryWaypointHelper.jclass, "jm_getWaypointLayer_0", PrimaryWaypointHelper.jvm_getWaypointLayer_0)

PrimaryWaypointHelper.jvm_setWaypointLayer_1 <- function(this, waypointLayer) {
        this$waypointLayer <- waypointLayer
}
JR.defineMethod(PrimaryWaypointHelper.jclass, "jm_setWaypointLayer_1", PrimaryWaypointHelper.jvm_setWaypointLayer_1)



