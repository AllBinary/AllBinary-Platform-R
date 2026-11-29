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

HardDriveController.jclass <- JR.newClass("HardDriveController", function() JObject.jclass, function() list(HardwareComponentInterface.jclass, HardDriveControllerInterface.jclass),
    list(data = NULL), FALSE)
HardDriveController.jclinitDone <- FALSE
HardDriveController.jclinit <- function() {
    if (!HardDriveController.jclinitDone) {
        HardDriveController.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HardDriveController.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

HardDriveController.jinit_1 <- function(this, data) {
    JObject.jinit_0(this)
    HardDriveController.jfields(this)
        this$data <- data
    invisible(this)
}
HardDriveController.jnew_1 <- function(jp1) { this <- JR.newObject(HardDriveController.jclass); HardDriveController.jinit_1(this, jp1); this }

HardDriveController.jvm_compareTo_1 <- function(this, componentInterface) {
        return(TRUE)
}
JR.defineMethod(HardDriveController.jclass, "jm_compareTo_1", HardDriveController.jvm_compareTo_1)

HardDriveController.jvm_toString_0 <- function(this) {
        return(this$data)
}
JR.defineMethod(HardDriveController.jclass, "jm_toString_0", HardDriveController.jvm_toString_0)



