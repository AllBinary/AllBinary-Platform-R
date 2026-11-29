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
# package org.allbinary.input.gyro

OrientationData.jclass <- JR.newClass("OrientationData", function() JObject.jclass, function() list(),
    list(ORIENTATION_SENSOR_INPUT = NULL, ORIENTATION_TYPE = NULL), FALSE)
OrientationData.jcell_SINGLETON <- NULL
OrientationData.jclinitDone <- FALSE
OrientationData.jclinit <- function() {
    if (!OrientationData.jclinitDone) {
        OrientationData.jclinitDone <<- TRUE
        OrientationData.jcell_SINGLETON <<- OrientationData.jnew_0()
    }
    invisible(NULL)
}
OrientationData.jstatic_SINGLETON <- function() { OrientationData.jclinit(); OrientationData.jcell_SINGLETON }
OrientationData.jsetstatic_SINGLETON <- function(jvalue) { OrientationData.jclinit(); OrientationData.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

OrientationData.jfields <- function(this) {
    this$ORIENTATION_SENSOR_INPUT <- "Orientation Sensor Input"
    this$ORIENTATION_TYPE <- "Orientation Type"
    invisible(NULL)
}

OrientationData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrientationData.jfields(this)
    invisible(this)
}
OrientationData.jnew_0 <- function() { this <- JR.newObject(OrientationData.jclass); OrientationData.jinit_0(this); this }

OrientationData.jm_getInstance_0 <- function() {
        return(OrientationData.jstatic_SINGLETON())
}



