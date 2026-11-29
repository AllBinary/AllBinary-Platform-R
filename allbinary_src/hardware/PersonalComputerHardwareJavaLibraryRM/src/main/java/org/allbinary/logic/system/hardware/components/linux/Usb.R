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
# package org.allbinary.logic.system.hardware.components.linux

Usb.jclass <- JR.newClass("Usb", function() JObject.jclass, function() list(HardwareComponentInterface.jclass, UsbInterface.jclass),
    list(data = NULL), FALSE)
Usb.jclinitDone <- FALSE
Usb.jclinit <- function() {
    if (!Usb.jclinitDone) {
        Usb.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Usb.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Usb.jinit_1 <- function(this, data) {
    JObject.jinit_0(this)
    Usb.jfields(this)
        this$data <- data
    invisible(this)
}
Usb.jnew_1 <- function(jp1) { this <- JR.newObject(Usb.jclass); Usb.jinit_1(this, jp1); this }

Usb.jvm_compareTo_1 <- function(this, componentInterface) {
        return(TRUE)
}
JR.defineMethod(Usb.jclass, "jm_compareTo_1", Usb.jvm_compareTo_1)

Usb.jvm_toString_0 <- function(this) {
        return(this$data)
}
JR.defineMethod(Usb.jclass, "jm_toString_0", Usb.jvm_toString_0)



