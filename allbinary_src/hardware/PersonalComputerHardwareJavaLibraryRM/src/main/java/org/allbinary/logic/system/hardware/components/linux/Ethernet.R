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

Ethernet.jclass <- JR.newClass("Ethernet", function() JObject.jclass, function() list(HardwareComponentInterface.jclass, EthernetInterface.jclass),
    list(data = NULL), FALSE)
Ethernet.jclinitDone <- FALSE
Ethernet.jclinit <- function() {
    if (!Ethernet.jclinitDone) {
        Ethernet.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Ethernet.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Ethernet.jinit_1 <- function(this, data) {
    JObject.jinit_0(this)
    Ethernet.jfields(this)
        this$data <- data
    invisible(this)
}
Ethernet.jnew_1 <- function(jp1) { this <- JR.newObject(Ethernet.jclass); Ethernet.jinit_1(this, jp1); this }

Ethernet.jvm_compareTo_1 <- function(this, componentInterface) {
        return(TRUE)
}
JR.defineMethod(Ethernet.jclass, "jm_compareTo_1", Ethernet.jvm_compareTo_1)

Ethernet.jvm_toString_0 <- function(this) {
        return(this$data)
}
JR.defineMethod(Ethernet.jclass, "jm_toString_0", Ethernet.jvm_toString_0)



