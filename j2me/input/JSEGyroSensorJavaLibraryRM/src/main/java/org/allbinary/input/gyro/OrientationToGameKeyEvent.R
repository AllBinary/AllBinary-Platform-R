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

OrientationToGameKeyEvent.jclass <- JR.newClass("OrientationToGameKeyEvent", function() JObject.jclass, function() list(),
    list(allBinaryGyroSensor = NULL, MIN = 0), FALSE)
OrientationToGameKeyEvent.jclinitDone <- FALSE
OrientationToGameKeyEvent.jclinit <- function() {
    if (!OrientationToGameKeyEvent.jclinitDone) {
        OrientationToGameKeyEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrientationToGameKeyEvent.jfields <- function(this) {
    invisible(NULL)
    this$MIN <- 15
    invisible(NULL)
}

OrientationToGameKeyEvent.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrientationToGameKeyEvent.jfields(this)
        if (JR.send(Features.jm_getInstance_0(), "jm_isFeature_1", JR.get(SensorFeatureFactory.jm_getInstance_0(), "NO_ORIENTATION"))) {
            this$allBinaryGyroSensor <- NoGyroSensor.jnew_0()
        } else {
            JR.throw(Exception.jnew_1("Not Such Feature"))
        }
    invisible(this)
}
OrientationToGameKeyEvent.jnew_0 <- function() { this <- JR.newObject(OrientationToGameKeyEvent.jclass); OrientationToGameKeyEvent.jinit_0(this); this }

OrientationToGameKeyEvent.jvm_setAllBinaryGyroSensor_1 <- function(this, allBinaryGyroSensor) {
        this$allBinaryGyroSensor <- allBinaryGyroSensor
}
JR.defineMethod(OrientationToGameKeyEvent.jclass, "jm_setAllBinaryGyroSensor_1", OrientationToGameKeyEvent.jvm_setAllBinaryGyroSensor_1)

OrientationToGameKeyEvent.jvm_getAllBinaryGyroSensor_0 <- function(this) {
        return(this$allBinaryGyroSensor)
}
JR.defineMethod(OrientationToGameKeyEvent.jclass, "jm_getAllBinaryGyroSensor_0", OrientationToGameKeyEvent.jvm_getAllBinaryGyroSensor_0)

OrientationToGameKeyEvent.jvm_process_0 <- function(this) {
}
JR.defineMethod(OrientationToGameKeyEvent.jclass, "jm_process_0", OrientationToGameKeyEvent.jvm_process_0)

OrientationToGameKeyEvent.jvm_updateGameKeyEvents_4 <- function(this, orientation, yaw, pitch, roll) {
}
JR.defineMethod(OrientationToGameKeyEvent.jclass, "jm_updateGameKeyEvents_4", OrientationToGameKeyEvent.jvm_updateGameKeyEvents_4)



