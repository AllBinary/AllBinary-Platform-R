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

NoGyroSensor.jclass <- JR.newClass("NoGyroSensor", function() AllBinaryOrientationSensor.jclass, function() list(AllBinarySensorListener.jclass),
    list(), FALSE)
NoGyroSensor.jclinitDone <- FALSE
NoGyroSensor.jclinit <- function() {
    if (!NoGyroSensor.jclinitDone) {
        NoGyroSensor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoGyroSensor.jfields <- function(this) {
    invisible(NULL)
}

NoGyroSensor.jinit_0 <- function(this) {
    AllBinaryOrientationSensor.jinit_0(this)
    NoGyroSensor.jfields(this)
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
    invisible(this)
}
NoGyroSensor.jnew_0 <- function() { this <- JR.newObject(NoGyroSensor.jclass); NoGyroSensor.jinit_0(this); this }

NoGyroSensor.jvm_getOrientation_0 <- function(this) {
        return(Orientation.jstatic_NONE())
}
JR.defineMethod(NoGyroSensor.jclass, "jm_getOrientation_0", NoGyroSensor.jvm_getOrientation_0)

NoGyroSensor.jvm_onSensorChange_0 <- function(this) {
}
JR.defineMethod(NoGyroSensor.jclass, "jm_onSensorChange_0", NoGyroSensor.jvm_onSensorChange_0)



