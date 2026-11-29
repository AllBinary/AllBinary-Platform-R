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
# package org.allbinary.input.magnetic.field

NoMagneticFieldSensor.jclass <- JR.newClass("NoMagneticFieldSensor", function() AllBinaryMagneticFieldSensor.jclass, function() list(AllBinarySensorListener.jclass),
    list(), FALSE)
NoMagneticFieldSensor.jclinitDone <- FALSE
NoMagneticFieldSensor.jclinit <- function() {
    if (!NoMagneticFieldSensor.jclinitDone) {
        NoMagneticFieldSensor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoMagneticFieldSensor.jfields <- function(this) {
    invisible(NULL)
}
NoMagneticFieldSensor.jinit_0 <- function(this) {
    AllBinaryMagneticFieldSensor.jinit_0(this)
    NoMagneticFieldSensor.jfields(this)
    invisible(this)
}
NoMagneticFieldSensor.jnew_0 <- function() { this <- JR.newObject(NoMagneticFieldSensor.jclass); NoMagneticFieldSensor.jinit_0(this); this }

NoMagneticFieldSensor.jvm_getOrientation_0 <- function(this) {
        return(Orientation.jstatic_NONE())
}
JR.defineMethod(NoMagneticFieldSensor.jclass, "jm_getOrientation_0", NoMagneticFieldSensor.jvm_getOrientation_0)

NoMagneticFieldSensor.jvm_onSensorChange_0 <- function(this) {
}
JR.defineMethod(NoMagneticFieldSensor.jclass, "jm_onSensorChange_0", NoMagneticFieldSensor.jvm_onSensorChange_0)



