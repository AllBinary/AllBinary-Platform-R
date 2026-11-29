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

NoAccelerometerSensor.jclass <- JR.newClass("NoAccelerometerSensor", function() AllBinaryOrientationSensor.jclass, function() list(),
    list(), FALSE)
NoAccelerometerSensor.jclinitDone <- FALSE
NoAccelerometerSensor.jclinit <- function() {
    if (!NoAccelerometerSensor.jclinitDone) {
        NoAccelerometerSensor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoAccelerometerSensor.jfields <- function(this) {
    invisible(NULL)
}

NoAccelerometerSensor.jinit_0 <- function(this) {
    AllBinaryOrientationSensor.jinit_0(this)
    NoAccelerometerSensor.jfields(this)
    invisible(this)
}
NoAccelerometerSensor.jnew_0 <- function() { this <- JR.newObject(NoAccelerometerSensor.jclass); NoAccelerometerSensor.jinit_0(this); this }

NoAccelerometerSensor.jvm_getOrientation_0 <- function(this) {
        return(Orientation.jstatic_NONE())
}
JR.defineMethod(NoAccelerometerSensor.jclass, "jm_getOrientation_0", NoAccelerometerSensor.jvm_getOrientation_0)

NoAccelerometerSensor.jvm_onSensorChange_0 <- function(this) {
}
JR.defineMethod(NoAccelerometerSensor.jclass, "jm_onSensorChange_0", NoAccelerometerSensor.jvm_onSensorChange_0)



