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

AllBinaryOrientationSensor.jclass <- JR.newClass("AllBinaryOrientationSensor", function() AllBinarySensor.jclass, function() list(),
    list(sensorDataFloatArray = NULL, listener = NULL), FALSE)
AllBinaryOrientationSensor.jcell_NULL_ALLBINARY_ORIENTATION_SENSOR <- NULL
AllBinaryOrientationSensor.jclinitDone <- FALSE
AllBinaryOrientationSensor.jclinit <- function() {
    if (!AllBinaryOrientationSensor.jclinitDone) {
        AllBinaryOrientationSensor.jclinitDone <<- TRUE
        AllBinaryOrientationSensor.jcell_NULL_ALLBINARY_ORIENTATION_SENSOR <<- AllBinaryOrientationSensor.jnew_0()
    }
    invisible(NULL)
}
AllBinaryOrientationSensor.jstatic_NULL_ALLBINARY_ORIENTATION_SENSOR <- function() { AllBinaryOrientationSensor.jclinit(); AllBinaryOrientationSensor.jcell_NULL_ALLBINARY_ORIENTATION_SENSOR }
AllBinaryOrientationSensor.jsetstatic_NULL_ALLBINARY_ORIENTATION_SENSOR <- function(jvalue) { AllBinaryOrientationSensor.jclinit(); AllBinaryOrientationSensor.jcell_NULL_ALLBINARY_ORIENTATION_SENSOR <<- jvalue; invisible(jvalue) }

AllBinaryOrientationSensor.jfields <- function(this) {
    this$sensorDataFloatArray <- PrimitiveFloatUtil.jm_getArrayInstance_0()
    this$listener <- NoCompleteMotionGestureInputEventListener.jm_getInstance_0()
    invisible(NULL)
}

AllBinaryOrientationSensor.jinit_0 <- function(this) {
    AllBinarySensor.jinit_0(this)
    AllBinaryOrientationSensor.jfields(this)
    invisible(this)
}
AllBinaryOrientationSensor.jnew_0 <- function() { this <- JR.newObject(AllBinaryOrientationSensor.jclass); AllBinaryOrientationSensor.jinit_0(this); this }

AllBinaryOrientationSensor.jvm_setCompleteMotionGestureInputEventListener_1 <- function(this, completeMotionGestureInputEventListenerInterface) {
        this$listener <- completeMotionGestureInputEventListenerInterface
}
JR.defineMethod(AllBinaryOrientationSensor.jclass, "jm_setCompleteMotionGestureInputEventListener_1", AllBinaryOrientationSensor.jvm_setCompleteMotionGestureInputEventListener_1)

AllBinaryOrientationSensor.jvm_getOrientation_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(AllBinaryOrientationSensor.jclass, "jm_getOrientation_0", AllBinaryOrientationSensor.jvm_getOrientation_0)



