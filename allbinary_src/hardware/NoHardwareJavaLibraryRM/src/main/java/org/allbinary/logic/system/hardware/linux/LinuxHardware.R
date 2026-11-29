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
# package org.allbinary.logic.system.hardware.linux

LinuxHardware.jclass <- JR.newClass("LinuxHardware", function() JObject.jclass, function() list(HardwareInterface.jclass),
    list(), FALSE)
LinuxHardware.jclinitDone <- FALSE
LinuxHardware.jclinit <- function() {
    if (!LinuxHardware.jclinitDone) {
        LinuxHardware.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LinuxHardware.jfields <- function(this) {
    invisible(NULL)
}

LinuxHardware.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LinuxHardware.jfields(this)
    invisible(this)
}
LinuxHardware.jnew_0 <- function() { this <- JR.newObject(LinuxHardware.jclass); LinuxHardware.jinit_0(this); this }

LinuxHardware.jvm_getMultimedia_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LinuxHardware.jclass, "jm_getMultimedia_1", LinuxHardware.jvm_getMultimedia_1)

LinuxHardware.jvm_getBridge_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LinuxHardware.jclass, "jm_getBridge_1", LinuxHardware.jvm_getBridge_1)

LinuxHardware.jvm_getCpu_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LinuxHardware.jclass, "jm_getCpu_1", LinuxHardware.jvm_getCpu_1)

LinuxHardware.jvm_getEthernet_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LinuxHardware.jclass, "jm_getEthernet_1", LinuxHardware.jvm_getEthernet_1)

LinuxHardware.jvm_getFireWire_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LinuxHardware.jclass, "jm_getFireWire_1", LinuxHardware.jvm_getFireWire_1)

LinuxHardware.jvm_getHardDriveController_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LinuxHardware.jclass, "jm_getHardDriveController_1", LinuxHardware.jvm_getHardDriveController_1)

LinuxHardware.jvm_getHardDrive_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LinuxHardware.jclass, "jm_getHardDrive_1", LinuxHardware.jvm_getHardDrive_1)

LinuxHardware.jvm_getMachineAccessControlAddress_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LinuxHardware.jclass, "jm_getMachineAccessControlAddress_1", LinuxHardware.jvm_getMachineAccessControlAddress_1)

LinuxHardware.jvm_getMonitor_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LinuxHardware.jclass, "jm_getMonitor_1", LinuxHardware.jvm_getMonitor_1)

LinuxHardware.jvm_getUsb_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LinuxHardware.jclass, "jm_getUsb_1", LinuxHardware.jvm_getUsb_1)

LinuxHardware.jvm_getVideo_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LinuxHardware.jclass, "jm_getVideo_1", LinuxHardware.jvm_getVideo_1)

LinuxHardware.jvm_getComponent_1 <- function(this, index) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(LinuxHardware.jclass, "jm_getComponent_1", LinuxHardware.jvm_getComponent_1)

LinuxHardware.jvm_toString_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(LinuxHardware.jclass, "jm_toString_0", LinuxHardware.jvm_toString_0)

LinuxHardware.jvm_compareTo_1 <- function(this, hardwareInterface) {
        return(TRUE)
}
JR.defineMethod(LinuxHardware.jclass, "jm_compareTo_1", LinuxHardware.jvm_compareTo_1)

LinuxHardware.jvm_difference_1 <- function(this, hardwareInterface) {
        return(JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE"))
}
JR.defineMethod(LinuxHardware.jclass, "jm_difference_1", LinuxHardware.jvm_difference_1)

LinuxHardware.jvm_isNextHardware_1 <- function(this, nextLine) {
        return(FALSE)
}
JR.defineMethod(LinuxHardware.jclass, "jm_isNextHardware_1", LinuxHardware.jvm_isNextHardware_1)



