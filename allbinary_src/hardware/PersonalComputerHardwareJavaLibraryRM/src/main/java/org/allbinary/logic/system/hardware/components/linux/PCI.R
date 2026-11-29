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

PCI.jclass <- JR.newClass("PCI", function() JObject.jclass, function() list(HardwareComponentInterface.jclass, VideoInterface.jclass),
    list(data = NULL), FALSE)
PCI.jclinitDone <- FALSE
PCI.jclinit <- function() {
    if (!PCI.jclinitDone) {
        PCI.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PCI.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PCI.jinit_1 <- function(this, data) {
    JObject.jinit_0(this)
    PCI.jfields(this)
        this$data <- data
    invisible(this)
}
PCI.jnew_1 <- function(jp1) { this <- JR.newObject(PCI.jclass); PCI.jinit_1(this, jp1); this }

PCI.jvm_compareTo_1 <- function(this, componentInterface) {
        return(TRUE)
}
JR.defineMethod(PCI.jclass, "jm_compareTo_1", PCI.jvm_compareTo_1)

PCI.jvm_toString_0 <- function(this) {
        return(this$data)
}
JR.defineMethod(PCI.jclass, "jm_toString_0", PCI.jvm_toString_0)



