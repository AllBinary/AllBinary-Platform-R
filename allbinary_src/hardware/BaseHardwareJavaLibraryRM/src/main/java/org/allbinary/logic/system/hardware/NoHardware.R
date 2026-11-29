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
# package org.allbinary.logic.system.hardware

NoHardware.jclass <- JR.newClass("NoHardware", function() JObject.jclass, function() list(HardwareInterface.jclass),
    list(), FALSE)
NoHardware.jcell_instance <- NULL
NoHardware.jclinitDone <- FALSE
NoHardware.jclinit <- function() {
    if (!NoHardware.jclinitDone) {
        NoHardware.jclinitDone <<- TRUE
        NoHardware.jcell_instance <<- NoHardware.jnew_0()
    }
    invisible(NULL)
}
NoHardware.jstatic_instance <- function() { NoHardware.jclinit(); NoHardware.jcell_instance }
NoHardware.jsetstatic_instance <- function(jvalue) { NoHardware.jclinit(); NoHardware.jcell_instance <<- jvalue; invisible(jvalue) }

NoHardware.jfields <- function(this) {
    invisible(NULL)
}
NoHardware.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NoHardware.jfields(this)
    invisible(this)
}
NoHardware.jnew_0 <- function() { this <- JR.newObject(NoHardware.jclass); NoHardware.jinit_0(this); this }

NoHardware.jm_getInstance_0 <- function() {
        return(NoHardware.jstatic_instance())
}

NoHardware.jvm_getComponent_1 <- function(this, index) {
        return(NoHardwareComponent.jm_getInstance_0())
}
JR.defineMethod(NoHardware.jclass, "jm_getComponent_1", NoHardware.jvm_getComponent_1)

NoHardware.jvm_toString_0 <- function(this) {
        return("No Hardware")
}
JR.defineMethod(NoHardware.jclass, "jm_toString_0", NoHardware.jvm_toString_0)

NoHardware.jvm_compareTo_1 <- function(this, hardwareInterface) {
        return(TRUE)
}
JR.defineMethod(NoHardware.jclass, "jm_compareTo_1", NoHardware.jvm_compareTo_1)

NoHardware.jvm_difference_1 <- function(this, hardwareInterface) {
        return(JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE"))
}
JR.defineMethod(NoHardware.jclass, "jm_difference_1", NoHardware.jvm_difference_1)



