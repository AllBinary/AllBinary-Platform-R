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

AccelerometerSensorUpdateProcessor.jclass <- JR.newClass("AccelerometerSensorUpdateProcessor", function() Processor.jclass, function() list(),
    list(), FALSE)
AccelerometerSensorUpdateProcessor.jclinitDone <- FALSE
AccelerometerSensorUpdateProcessor.jclinit <- function() {
    if (!AccelerometerSensorUpdateProcessor.jclinitDone) {
        AccelerometerSensorUpdateProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AccelerometerSensorUpdateProcessor.jfields <- function(this) {
    invisible(NULL)
}
AccelerometerSensorUpdateProcessor.jinit_0 <- function(this) {
    Processor.jinit_0(this)
    AccelerometerSensorUpdateProcessor.jfields(this)
    invisible(this)
}
AccelerometerSensorUpdateProcessor.jnew_0 <- function() { this <- JR.newObject(AccelerometerSensorUpdateProcessor.jclass); AccelerometerSensorUpdateProcessor.jinit_0(this); this }

AccelerometerSensorUpdateProcessor.jvm_process_0 <- function(this) {
        sensorFeatureFactory <- SensorFeatureFactory.jm_getInstance_0()
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(sensorFeatureFactory, "ORIENTATION_SENSORS"))) {
            JR.send(AccelerometerSensorFactory.jm_getInstance_0(), "jm_setCompleteMotionGestureInputEventListener_1", SingleKeyPressGameKeyFromMotionGestureEventListener.jnew_0())
        } else if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(sensorFeatureFactory, "SIMULATED_ORIENTATION_SENSORS"))) {
            JR.send(AccelerometerSensorFactory.jm_getInstance_0(), "jm_setCompleteMotionGestureInputEventListener_1", SingleKeyPressGameKeyFromMotionGestureEventListener.jnew_0())
        } else if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(sensorFeatureFactory, "NO_ORIENTATION"))) {
            JR.send(AccelerometerSensorFactory.jm_getInstance_0(), "jm_setCompleteMotionGestureInputEventListener_1", NoCompleteMotionGestureInputEventListener.jm_getInstance_0())
        } else {
            JR.throw(Exception.jnew_1("Sensor Feature Not Set"))
        }
}
JR.defineMethod(AccelerometerSensorUpdateProcessor.jclass, "jm_process_0", AccelerometerSensorUpdateProcessor.jvm_process_0)



