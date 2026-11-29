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
# package org.allbinary.logic.system.hardware.windows

WindowsHardware.jclass <- JR.newClass("WindowsHardware", function() JObject.jclass, function() list(HardwareInterface.jclass),
    list(), FALSE)
WindowsHardware.jclinitDone <- FALSE
WindowsHardware.jclinit <- function() {
    if (!WindowsHardware.jclinitDone) {
        WindowsHardware.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WindowsHardware.jfields <- function(this) {
    invisible(NULL)
}

WindowsHardware.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WindowsHardware.jfields(this)
    invisible(this)
}
WindowsHardware.jnew_0 <- function() { this <- JR.newObject(WindowsHardware.jclass); WindowsHardware.jinit_0(this); this }

WindowsHardware.jvm_getMultimedia_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WindowsHardware.jclass, "jm_getMultimedia_1", WindowsHardware.jvm_getMultimedia_1)

WindowsHardware.jvm_getBridge_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WindowsHardware.jclass, "jm_getBridge_1", WindowsHardware.jvm_getBridge_1)

WindowsHardware.jvm_getCpu_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WindowsHardware.jclass, "jm_getCpu_1", WindowsHardware.jvm_getCpu_1)

WindowsHardware.jvm_getEthernet_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WindowsHardware.jclass, "jm_getEthernet_1", WindowsHardware.jvm_getEthernet_1)

WindowsHardware.jvm_getFireWire_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WindowsHardware.jclass, "jm_getFireWire_1", WindowsHardware.jvm_getFireWire_1)

WindowsHardware.jvm_getHardDriveController_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WindowsHardware.jclass, "jm_getHardDriveController_1", WindowsHardware.jvm_getHardDriveController_1)

WindowsHardware.jvm_getHardDrive_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WindowsHardware.jclass, "jm_getHardDrive_1", WindowsHardware.jvm_getHardDrive_1)

WindowsHardware.jvm_getMachineAccessControlAddress_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WindowsHardware.jclass, "jm_getMachineAccessControlAddress_1", WindowsHardware.jvm_getMachineAccessControlAddress_1)

WindowsHardware.jvm_getMonitor_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WindowsHardware.jclass, "jm_getMonitor_1", WindowsHardware.jvm_getMonitor_1)

WindowsHardware.jvm_getUsb_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WindowsHardware.jclass, "jm_getUsb_1", WindowsHardware.jvm_getUsb_1)

WindowsHardware.jvm_getVideo_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WindowsHardware.jclass, "jm_getVideo_1", WindowsHardware.jvm_getVideo_1)

WindowsHardware.jvm_getComponent_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(WindowsHardware.jclass, "jm_getComponent_1", WindowsHardware.jvm_getComponent_1)

WindowsHardware.jvm_toString_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(WindowsHardware.jclass, "jm_toString_0", WindowsHardware.jvm_toString_0)

WindowsHardware.jvm_compareTo_1 <- function(this, hardwareInterface) {
        return(TRUE)
}
JR.defineMethod(WindowsHardware.jclass, "jm_compareTo_1", WindowsHardware.jvm_compareTo_1)

WindowsHardware.jvm_difference_1 <- function(this, hardwareInterface) {
        return(JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE"))
}
JR.defineMethod(WindowsHardware.jclass, "jm_difference_1", WindowsHardware.jvm_difference_1)



