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

GyroSensorFactory.jclass <- JR.newClass("GyroSensorFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
GyroSensorFactory.jcell_allBinaryGyroSensor <- NULL
GyroSensorFactory.jclinitDone <- FALSE
GyroSensorFactory.jclinit <- function() {
    if (!GyroSensorFactory.jclinitDone) {
        GyroSensorFactory.jclinitDone <<- TRUE
        GyroSensorFactory.jcell_allBinaryGyroSensor <<- AllBinaryOrientationSensor.jstatic_NULL_ALLBINARY_ORIENTATION_SENSOR()
    }
    invisible(NULL)
}
GyroSensorFactory.jstatic_allBinaryGyroSensor <- function() { GyroSensorFactory.jclinit(); GyroSensorFactory.jcell_allBinaryGyroSensor }
GyroSensorFactory.jsetstatic_allBinaryGyroSensor <- function(jvalue) { GyroSensorFactory.jclinit(); GyroSensorFactory.jcell_allBinaryGyroSensor <<- jvalue; invisible(jvalue) }

GyroSensorFactory.jfields <- function(this) {
    invisible(NULL)
}
GyroSensorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GyroSensorFactory.jfields(this)
    invisible(this)
}
GyroSensorFactory.jnew_0 <- function() { this <- JR.newObject(GyroSensorFactory.jclass); GyroSensorFactory.jinit_0(this); this }

GyroSensorFactory.jm_init_0 <- function() {
        GyroSensorFactory.jsetstatic_allBinaryGyroSensor(NoGyroSensor.jnew_0())
}

GyroSensorFactory.jm_getInstance_0 <- function() {
        return(GyroSensorFactory.jstatic_allBinaryGyroSensor())
}



