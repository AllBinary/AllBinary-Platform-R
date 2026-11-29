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
# package org.allbinary.logic.system.hardware.components.android

UnknownHardware.jclass <- JR.newClass("UnknownHardware", function() JObject.jclass, function() list(HardwareComponentInterface.jclass),
    list(data = NULL), FALSE)
UnknownHardware.jclinitDone <- FALSE
UnknownHardware.jclinit <- function() {
    if (!UnknownHardware.jclinitDone) {
        UnknownHardware.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UnknownHardware.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

UnknownHardware.jinit_1 <- function(this, data) {
    JObject.jinit_0(this)
    UnknownHardware.jfields(this)
        this$data <- data
    invisible(this)
}
UnknownHardware.jnew_1 <- function(jp1) { this <- JR.newObject(UnknownHardware.jclass); UnknownHardware.jinit_1(this, jp1); this }

UnknownHardware.jvm_compareTo_1 <- function(this, componentInterface) {
        return(TRUE)
}
JR.defineMethod(UnknownHardware.jclass, "jm_compareTo_1", UnknownHardware.jvm_compareTo_1)

UnknownHardware.jvm_toString_0 <- function(this) {
        return(this$data)
}
JR.defineMethod(UnknownHardware.jclass, "jm_toString_0", UnknownHardware.jvm_toString_0)



