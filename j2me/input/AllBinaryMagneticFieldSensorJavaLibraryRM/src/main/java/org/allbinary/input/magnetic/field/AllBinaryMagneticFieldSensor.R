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

AllBinaryMagneticFieldSensor.jclass <- JR.newClass("AllBinaryMagneticFieldSensor", function() AllBinarySensor.jclass, function() list(),
    list(), FALSE)
AllBinaryMagneticFieldSensor.jclinitDone <- FALSE
AllBinaryMagneticFieldSensor.jclinit <- function() {
    if (!AllBinaryMagneticFieldSensor.jclinitDone) {
        AllBinaryMagneticFieldSensor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryMagneticFieldSensor.jfields <- function(this) {
    invisible(NULL)
}

AllBinaryMagneticFieldSensor.jinit_0 <- function(this) {
    AllBinarySensor.jinit_0(this)
    AllBinaryMagneticFieldSensor.jfields(this)
    invisible(this)
}
AllBinaryMagneticFieldSensor.jnew_0 <- function() { this <- JR.newObject(AllBinaryMagneticFieldSensor.jclass); AllBinaryMagneticFieldSensor.jinit_0(this); this }



