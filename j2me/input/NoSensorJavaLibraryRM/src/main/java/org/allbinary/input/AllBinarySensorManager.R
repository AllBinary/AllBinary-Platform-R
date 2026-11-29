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
# package org.allbinary.input

AllBinarySensorManager.jclass <- JR.newClass("AllBinarySensorManager", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, ORIENTATION_SENSOR_INPUT = NULL, ORIENTATION_TYPE = NULL, list = NULL), FALSE)
AllBinarySensorManager.jcell_instance <- NULL
AllBinarySensorManager.jclinitDone <- FALSE
AllBinarySensorManager.jclinit <- function() {
    if (!AllBinarySensorManager.jclinitDone) {
        AllBinarySensorManager.jclinitDone <<- TRUE
        AllBinarySensorManager.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
AllBinarySensorManager.jstatic_instance <- function() { AllBinarySensorManager.jclinit(); AllBinarySensorManager.jcell_instance }
AllBinarySensorManager.jsetstatic_instance <- function(jvalue) { AllBinarySensorManager.jclinit(); AllBinarySensorManager.jcell_instance <<- jvalue; invisible(jvalue) }

AllBinarySensorManager.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$ORIENTATION_SENSOR_INPUT <- "Orientation Sensor Input"
    this$ORIENTATION_TYPE <- "Orientation Type"
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

AllBinarySensorManager.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllBinarySensorManager.jfields(this)
        jcaught1 <- tryCatch({
            GyroSensorFactory.jm_init_0()
            AccelerometerSensorFactory.jm_init_0()
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "CONSTRUCTOR"), e)
            } else JR.throw(jcaught1)
        }
    invisible(this)
}
AllBinarySensorManager.jnew_0 <- function() { this <- JR.newObject(AllBinarySensorManager.jclass); AllBinarySensorManager.jinit_0(this); this }

AllBinarySensorManager.jm_getInstance_0 <- function() {
        if (JR.same(AllBinarySensorManager.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            AllBinarySensorManager.jsetstatic_instance(AllBinarySensorManager.jnew_0())
        }
        return(AllBinarySensorManager.jstatic_instance())
}

AllBinarySensorManager.jvm_init_0 <- function(this) {
}
JR.defineMethod(AllBinarySensorManager.jclass, "jm_init_0", AllBinarySensorManager.jvm_init_0)

AllBinarySensorManager.jvm_getSensorNamesList_0 <- function(this) {
        return(this$list)
}
JR.defineMethod(AllBinarySensorManager.jclass, "jm_getSensorNamesList_0", AllBinarySensorManager.jvm_getSensorNamesList_0)

AllBinarySensorManager.jvm_shutdown_0 <- function(this) {
}
JR.defineMethod(AllBinarySensorManager.jclass, "jm_shutdown_0", AllBinarySensorManager.jvm_shutdown_0)



