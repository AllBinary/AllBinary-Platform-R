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

AllBinarySensor.jclass <- JR.newClass("AllBinarySensor", function() JObject.jclass, function() list(AllBinarySensorListener.jclass),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
AllBinarySensor.jcell_NULL_ALLBINARY_SENSOR <- NULL
AllBinarySensor.jcell_max <- 0
AllBinarySensor.jclinitDone <- FALSE
AllBinarySensor.jclinit <- function() {
    if (!AllBinarySensor.jclinitDone) {
        AllBinarySensor.jclinitDone <<- TRUE
        AllBinarySensor.jcell_NULL_ALLBINARY_SENSOR <<- AllBinarySensor.jnew_0()
        AllBinarySensor.jcell_max <<- 100
    }
    invisible(NULL)
}
AllBinarySensor.jstatic_NULL_ALLBINARY_SENSOR <- function() { AllBinarySensor.jclinit(); AllBinarySensor.jcell_NULL_ALLBINARY_SENSOR }
AllBinarySensor.jsetstatic_NULL_ALLBINARY_SENSOR <- function(jvalue) { AllBinarySensor.jclinit(); AllBinarySensor.jcell_NULL_ALLBINARY_SENSOR <<- jvalue; invisible(jvalue) }
AllBinarySensor.jstatic_max <- function() { AllBinarySensor.jclinit(); AllBinarySensor.jcell_max }
AllBinarySensor.jsetstatic_max <- function(jvalue) { AllBinarySensor.jclinit(); AllBinarySensor.jcell_max <<- jvalue; invisible(jvalue) }

AllBinarySensor.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

AllBinarySensor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AllBinarySensor.jfields(this)
    invisible(this)
}
AllBinarySensor.jnew_0 <- function() { this <- JR.newObject(AllBinarySensor.jclass); AllBinarySensor.jinit_0(this); this }

AllBinarySensor.jvm_init_0 <- function(this) {
}
JR.defineMethod(AllBinarySensor.jclass, "jm_init_0", AllBinarySensor.jvm_init_0)

AllBinarySensor.jvm_update_0 <- function(this) {
}
JR.defineMethod(AllBinarySensor.jclass, "jm_update_0", AllBinarySensor.jvm_update_0)

AllBinarySensor.jm_setMax_1 <- function(max) {
        AllBinarySensor.jsetstatic_max(max)
}

AllBinarySensor.jm_getMax_0 <- function() {
        return(AllBinarySensor.jstatic_max())
}

AllBinarySensor.jvm_getId_0 <- function(this) {
        return(AllBinarySensor.jm_getMax_0())
}
JR.defineMethod(AllBinarySensor.jclass, "jm_getId_0", AllBinarySensor.jvm_getId_0)

AllBinarySensor.jvm_shutdown_0 <- function(this) {
        JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "shutdown")
}
JR.defineMethod(AllBinarySensor.jclass, "jm_shutdown_0", AllBinarySensor.jvm_shutdown_0)

AllBinarySensor.jvm_onSensorChange_0 <- function(this) {
        ForcedLogUtil.jm_log_2(JR.get(this$commonStrings, "NOT_IMPLEMENTED"), this)
}
JR.defineMethod(AllBinarySensor.jclass, "jm_onSensorChange_0", AllBinarySensor.jvm_onSensorChange_0)



