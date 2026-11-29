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
# package org.allbinary.input.accelerometer

AccelerometerSensorFactory.jclass <- JR.newClass("AccelerometerSensorFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
AccelerometerSensorFactory.jcell_allBinaryAccelerometerSensor <- NULL
AccelerometerSensorFactory.jclinitDone <- FALSE
AccelerometerSensorFactory.jclinit <- function() {
    if (!AccelerometerSensorFactory.jclinitDone) {
        AccelerometerSensorFactory.jclinitDone <<- TRUE
        AccelerometerSensorFactory.jcell_allBinaryAccelerometerSensor <<- AllBinaryOrientationSensor.jstatic_NULL_ALLBINARY_ORIENTATION_SENSOR()
    }
    invisible(NULL)
}
AccelerometerSensorFactory.jstatic_allBinaryAccelerometerSensor <- function() { AccelerometerSensorFactory.jclinit(); AccelerometerSensorFactory.jcell_allBinaryAccelerometerSensor }
AccelerometerSensorFactory.jsetstatic_allBinaryAccelerometerSensor <- function(jvalue) { AccelerometerSensorFactory.jclinit(); AccelerometerSensorFactory.jcell_allBinaryAccelerometerSensor <<- jvalue; invisible(jvalue) }

AccelerometerSensorFactory.jfields <- function(this) {
    invisible(NULL)
}
AccelerometerSensorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AccelerometerSensorFactory.jfields(this)
    invisible(this)
}
AccelerometerSensorFactory.jnew_0 <- function() { this <- JR.newObject(AccelerometerSensorFactory.jclass); AccelerometerSensorFactory.jinit_0(this); this }

AccelerometerSensorFactory.jm_init_0 <- function() {
        features <- Features.jm_getInstance_0()
        sensorFeatureFactory <- SensorFeatureFactory.jm_getInstance_0()
        if (JR.send(features, "jm_isFeature_1", JR.get(sensorFeatureFactory, "ORIENTATION_SENSORS"))) {
            JR.throw(Exception.jnew_1("No Orientation Sensors"))
        } else if (JR.send(features, "jm_isFeature_1", JR.get(sensorFeatureFactory, "SIMULATED_ORIENTATION_SENSORS"))) {
            JR.throw(Exception.jnew_1("No Simulation Sensors"))
        } else if (JR.send(features, "jm_isFeature_1", JR.get(sensorFeatureFactory, "NO_ORIENTATION"))) {
            AccelerometerSensorFactory.jsetstatic_allBinaryAccelerometerSensor(NoAccelerometerSensor.jnew_0())
        } else {
            JR.throw(Exception.jnew_1("Not Such SensorFeature"))
        }
}

AccelerometerSensorFactory.jm_getInstance_0 <- function() {
        return(AccelerometerSensorFactory.jstatic_allBinaryAccelerometerSensor())
}



