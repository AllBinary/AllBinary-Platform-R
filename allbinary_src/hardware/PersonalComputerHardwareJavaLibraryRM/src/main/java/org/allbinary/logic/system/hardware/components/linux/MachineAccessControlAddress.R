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

MachineAccessControlAddress.jclass <- JR.newClass("MachineAccessControlAddress", function() JObject.jclass, function() list(HardwareComponentInterface.jclass, MachineAccessControlAddressInterface.jclass),
    list(), FALSE)
MachineAccessControlAddress.jclinitDone <- FALSE
MachineAccessControlAddress.jclinit <- function() {
    if (!MachineAccessControlAddress.jclinitDone) {
        MachineAccessControlAddress.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MachineAccessControlAddress.jfields <- function(this) {
    invisible(NULL)
}

MachineAccessControlAddress.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    MachineAccessControlAddress.jfields(this)
    invisible(this)
}
MachineAccessControlAddress.jnew_0 <- function() { this <- JR.newObject(MachineAccessControlAddress.jclass); MachineAccessControlAddress.jinit_0(this); this }

MachineAccessControlAddress.jvm_compareTo_1 <- function(this, componentInterface) {
        return(TRUE)
}
JR.defineMethod(MachineAccessControlAddress.jclass, "jm_compareTo_1", MachineAccessControlAddress.jvm_compareTo_1)

MachineAccessControlAddress.jvm_toString_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(MachineAccessControlAddress.jclass, "jm_toString_0", MachineAccessControlAddress.jvm_toString_0)



