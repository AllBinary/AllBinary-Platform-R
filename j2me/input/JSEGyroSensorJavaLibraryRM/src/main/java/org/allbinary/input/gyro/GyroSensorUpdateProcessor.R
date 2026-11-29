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

GyroSensorUpdateProcessor.jclass <- JR.newClass("GyroSensorUpdateProcessor", function() Processor.jclass, function() list(),
    list(), FALSE)
GyroSensorUpdateProcessor.jclinitDone <- FALSE
GyroSensorUpdateProcessor.jclinit <- function() {
    if (!GyroSensorUpdateProcessor.jclinitDone) {
        GyroSensorUpdateProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GyroSensorUpdateProcessor.jfields <- function(this) {
    invisible(NULL)
}
GyroSensorUpdateProcessor.jinit_0 <- function(this) {
    Processor.jinit_0(this)
    GyroSensorUpdateProcessor.jfields(this)
    invisible(this)
}
GyroSensorUpdateProcessor.jnew_0 <- function() { this <- JR.newObject(GyroSensorUpdateProcessor.jclass); GyroSensorUpdateProcessor.jinit_0(this); this }

GyroSensorUpdateProcessor.jvm_process_0 <- function(this) {
}
JR.defineMethod(GyroSensorUpdateProcessor.jclass, "jm_process_0", GyroSensorUpdateProcessor.jvm_process_0)



