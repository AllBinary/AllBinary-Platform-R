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
# package org.allbinary.android.input.motion

AnalogControllerConfigurationFactory.jclass <- JR.newClass("AnalogControllerConfigurationFactory", function() JObject.jclass, function() list(),
    list(SCALE_FACTOR = 0, SCALE_VALUE = 0, available = FALSE, analogControllerConfigurationEvent = NULL), FALSE)
AnalogControllerConfigurationFactory.jcell_instance <- NULL
AnalogControllerConfigurationFactory.jclinitDone <- FALSE
AnalogControllerConfigurationFactory.jclinit <- function() {
    if (!AnalogControllerConfigurationFactory.jclinitDone) {
        AnalogControllerConfigurationFactory.jclinitDone <<- TRUE
        AnalogControllerConfigurationFactory.jcell_instance <<- AnalogControllerConfigurationFactory.jnew_0()
    }
    invisible(NULL)
}
AnalogControllerConfigurationFactory.jstatic_instance <- function() { AnalogControllerConfigurationFactory.jclinit(); AnalogControllerConfigurationFactory.jcell_instance }
AnalogControllerConfigurationFactory.jsetstatic_instance <- function(jvalue) { AnalogControllerConfigurationFactory.jclinit(); AnalogControllerConfigurationFactory.jcell_instance <<- jvalue; invisible(jvalue) }

AnalogControllerConfigurationFactory.jfields <- function(this) {
    this$SCALE_FACTOR <- JR.get(ScaleFactorFactory.jm_getInstance_0(), "DEFAULT_SCALE_FACTOR")
    this$SCALE_VALUE <- JR.get(ScaleFactorFactory.jm_getInstance_0(), "DEFAULT_SCALE_VALUE")
    invisible(NULL)
    this$analogControllerConfigurationEvent <- AnalogControllerConfigurationEvent.jnew_1(this)
    invisible(NULL)
}

AnalogControllerConfigurationFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AnalogControllerConfigurationFactory.jfields(this)
    invisible(this)
}
AnalogControllerConfigurationFactory.jnew_0 <- function() { this <- JR.newObject(AnalogControllerConfigurationFactory.jclass); AnalogControllerConfigurationFactory.jinit_0(this); this }

AnalogControllerConfigurationFactory.jm_getInstance_0 <- function() {
        return(AnalogControllerConfigurationFactory.jstatic_instance())
}

AnalogControllerConfigurationFactory.jvm_isAvailable_0 <- function(this) {
        return(this$available)
}
JR.defineMethod(AnalogControllerConfigurationFactory.jclass, "jm_isAvailable_0", AnalogControllerConfigurationFactory.jvm_isAvailable_0)

AnalogControllerConfigurationFactory.jvm_setAvailable_1 <- function(this, available) {
        this$available <- available
        JR.send(AnalogControllerConfigurationEventHandler.jm_getInstance_0(), "jm_fireEvent_1", this$analogControllerConfigurationEvent)
}
JR.defineMethod(AnalogControllerConfigurationFactory.jclass, "jm_setAvailable_1", AnalogControllerConfigurationFactory.jvm_setAvailable_1)



