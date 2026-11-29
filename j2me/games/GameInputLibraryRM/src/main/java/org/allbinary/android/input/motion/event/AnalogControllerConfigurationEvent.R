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
# package org.allbinary.android.input.motion.event

AnalogControllerConfigurationEvent.jclass <- JR.newClass("AnalogControllerConfigurationEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(), FALSE)
AnalogControllerConfigurationEvent.jclinitDone <- FALSE
AnalogControllerConfigurationEvent.jclinit <- function() {
    if (!AnalogControllerConfigurationEvent.jclinitDone) {
        AnalogControllerConfigurationEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AnalogControllerConfigurationEvent.jfields <- function(this) {
    invisible(NULL)
}

AnalogControllerConfigurationEvent.jinit_1 <- function(this, anyType) {
        AllBinaryEventObject.jinit_1(this, anyType)
        AnalogControllerConfigurationEvent.jfields(this)
    invisible(this)
}
AnalogControllerConfigurationEvent.jnew_1 <- function(jp1) { this <- JR.newObject(AnalogControllerConfigurationEvent.jclass); AnalogControllerConfigurationEvent.jinit_1(this, jp1); this }



