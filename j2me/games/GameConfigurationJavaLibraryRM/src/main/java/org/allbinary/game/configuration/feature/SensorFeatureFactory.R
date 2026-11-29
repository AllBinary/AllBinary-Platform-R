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
# package org.allbinary.game.configuration.feature

SensorFeatureFactory.jclass <- JR.newClass("SensorFeatureFactory", function() JObject.jclass, function() list(),
    list(NO_ORIENTATION = NULL, ORIENTATION_SENSORS = NULL, SIMULATED_ORIENTATION_SENSORS = NULL, YAW = NULL, YAW_MINUS_RIGHT_PLUS_LEFT = NULL, YAW_MINUS_LEFT_PLUS_RIGHT = NULL, PITCH = NULL, ROLL = NULL), FALSE)
SensorFeatureFactory.jcell_instance <- NULL
SensorFeatureFactory.jclinitDone <- FALSE
SensorFeatureFactory.jclinit <- function() {
    if (!SensorFeatureFactory.jclinitDone) {
        SensorFeatureFactory.jclinitDone <<- TRUE
        SensorFeatureFactory.jcell_instance <<- SensorFeatureFactory.jnew_0()
    }
    invisible(NULL)
}
SensorFeatureFactory.jstatic_instance <- function() { SensorFeatureFactory.jclinit(); SensorFeatureFactory.jcell_instance }
SensorFeatureFactory.jsetstatic_instance <- function(jvalue) { SensorFeatureFactory.jclinit(); SensorFeatureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

SensorFeatureFactory.jfields <- function(this) {
    this$NO_ORIENTATION <- SensorFeature.jnew_1("No Orientation")
    this$ORIENTATION_SENSORS <- SensorFeature.jnew_1("Orientation Sensors")
    this$SIMULATED_ORIENTATION_SENSORS <- SensorFeature.jnew_1("Simulated Orientation Sensors")
    this$YAW <- SensorFeature.jnew_1("Yaw")
    this$YAW_MINUS_RIGHT_PLUS_LEFT <- SensorFeature.jnew_1("Yaw -Right +Left")
    this$YAW_MINUS_LEFT_PLUS_RIGHT <- SensorFeature.jnew_1("Yaw -Left +Right ")
    this$PITCH <- SensorFeature.jnew_1("Pitch")
    this$ROLL <- SensorFeature.jnew_1("Roll")
    invisible(NULL)
}

SensorFeatureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SensorFeatureFactory.jfields(this)
    invisible(this)
}
SensorFeatureFactory.jnew_0 <- function() { this <- JR.newObject(SensorFeatureFactory.jclass); SensorFeatureFactory.jinit_0(this); this }

SensorFeatureFactory.jm_getInstance_0 <- function() {
        return(SensorFeatureFactory.jstatic_instance())
}



