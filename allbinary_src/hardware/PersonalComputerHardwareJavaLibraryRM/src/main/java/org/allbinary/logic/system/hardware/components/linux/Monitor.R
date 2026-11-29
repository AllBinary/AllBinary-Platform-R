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

Monitor.jclass <- JR.newClass("Monitor", function() JObject.jclass, function() list(HardwareComponentInterface.jclass, MonitorInterface.jclass),
    list(data = NULL), FALSE)
Monitor.jclinitDone <- FALSE
Monitor.jclinit <- function() {
    if (!Monitor.jclinitDone) {
        Monitor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Monitor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Monitor.jinit_1 <- function(this, data) {
    JObject.jinit_0(this)
    Monitor.jfields(this)
        this$data <- data
    invisible(this)
}
Monitor.jnew_1 <- function(jp1) { this <- JR.newObject(Monitor.jclass); Monitor.jinit_1(this, jp1); this }

Monitor.jvm_compareTo_1 <- function(this, componentInterface) {
        return(TRUE)
}
JR.defineMethod(Monitor.jclass, "jm_compareTo_1", Monitor.jvm_compareTo_1)

Monitor.jvm_toString_0 <- function(this) {
        return(this$data)
}
JR.defineMethod(Monitor.jclass, "jm_toString_0", Monitor.jvm_toString_0)



