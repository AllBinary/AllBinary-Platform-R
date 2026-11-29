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

SensorGameUpdateProcessor.jclass <- JR.newClass("SensorGameUpdateProcessor", function() JObject.jclass, function() list(),
    list(inputSensor = NULL), FALSE)
SensorGameUpdateProcessor.jclinitDone <- FALSE
SensorGameUpdateProcessor.jclinit <- function() {
    if (!SensorGameUpdateProcessor.jclinitDone) {
        SensorGameUpdateProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SensorGameUpdateProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}
SensorGameUpdateProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SensorGameUpdateProcessor.jfields(this)
    invisible(this)
}
SensorGameUpdateProcessor.jnew_0 <- function() { this <- JR.newObject(SensorGameUpdateProcessor.jclass); SensorGameUpdateProcessor.jinit_0(this); this }

SensorGameUpdateProcessor.jvm_setInputSensor_1 <- function(this, inputSensor) {
        this$inputSensor <- inputSensor
}
JR.defineMethod(SensorGameUpdateProcessor.jclass, "jm_setInputSensor_1", SensorGameUpdateProcessor.jvm_setInputSensor_1)

SensorGameUpdateProcessor.jvm_getInputSensor_0 <- function(this) {
        return(this$inputSensor)
}
JR.defineMethod(SensorGameUpdateProcessor.jclass, "jm_getInputSensor_0", SensorGameUpdateProcessor.jvm_getInputSensor_0)

SensorGameUpdateProcessor.jvm_process_1 <- function(this, anyType) {
}
JR.defineMethod(SensorGameUpdateProcessor.jclass, "jm_process_1", SensorGameUpdateProcessor.jvm_process_1)

SensorGameUpdateProcessor.jvm_sendNotifications_1 <- function(this, anyType) {
}
JR.defineMethod(SensorGameUpdateProcessor.jclass, "jm_sendNotifications_1", SensorGameUpdateProcessor.jvm_sendNotifications_1)

SensorGameUpdateProcessor.jvm_isAnySensor_0 <- function(this) {
        if (JR.same(this$inputSensor, NoAllBinarySensor.jm_getInstance_0())) {
            return(FALSE)
        } else {
            return(TRUE)
        }
}
JR.defineMethod(SensorGameUpdateProcessor.jclass, "jm_isAnySensor_0", SensorGameUpdateProcessor.jvm_isAnySensor_0)

SensorGameUpdateProcessor.jvm_setNoSensors_0 <- function(this) {
        JR.send(GyroSensorFactory.jm_getInstance_0(), "jm_setCompleteMotionGestureInputEventListener_1", NoCompleteMotionGestureInputEventListener.jm_getInstance_0())
        JR.send(AccelerometerSensorFactory.jm_getInstance_0(), "jm_setCompleteMotionGestureInputEventListener_1", NoCompleteMotionGestureInputEventListener.jm_getInstance_0())
        JR.send(this, "jm_setInputSensor_1", NoAllBinarySensor.jm_getInstance_0())
}
JR.defineMethod(SensorGameUpdateProcessor.jclass, "jm_setNoSensors_0", SensorGameUpdateProcessor.jvm_setNoSensors_0)



