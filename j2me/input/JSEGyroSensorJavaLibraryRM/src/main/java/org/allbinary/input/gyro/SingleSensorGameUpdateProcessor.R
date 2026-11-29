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

SingleSensorGameUpdateProcessor.jclass <- JR.newClass("SingleSensorGameUpdateProcessor", function() SensorGameUpdateProcessor.jclass, function() list(),
    list(accelerometerSensorUpdateProcessor = NULL, gyroSensorUpdateProcessor = NULL), FALSE)
SingleSensorGameUpdateProcessor.jclinitDone <- FALSE
SingleSensorGameUpdateProcessor.jclinit <- function() {
    if (!SingleSensorGameUpdateProcessor.jclinitDone) {
        SingleSensorGameUpdateProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SingleSensorGameUpdateProcessor.jfields <- function(this) {
    this$accelerometerSensorUpdateProcessor <- AccelerometerSensorUpdateProcessor.jnew_0()
    this$gyroSensorUpdateProcessor <- GyroSensorUpdateProcessor.jnew_0()
    invisible(NULL)
}
SingleSensorGameUpdateProcessor.jinit_0 <- function(this) {
    SensorGameUpdateProcessor.jinit_0(this)
    SingleSensorGameUpdateProcessor.jfields(this)
    invisible(this)
}
SingleSensorGameUpdateProcessor.jnew_0 <- function() { this <- JR.newObject(SingleSensorGameUpdateProcessor.jclass); SingleSensorGameUpdateProcessor.jinit_0(this); this }

SingleSensorGameUpdateProcessor.jvm_process_1 <- function(this, anyType) {
        JR.send(this, "jm_setNoSensors_0")
}
JR.defineMethod(SingleSensorGameUpdateProcessor.jclass, "jm_process_1", SingleSensorGameUpdateProcessor.jvm_process_1)

SingleSensorGameUpdateProcessor.jvm_sendNotifications_1 <- function(this, anyType) {
}
JR.defineMethod(SingleSensorGameUpdateProcessor.jclass, "jm_sendNotifications_1", SingleSensorGameUpdateProcessor.jvm_sendNotifications_1)



