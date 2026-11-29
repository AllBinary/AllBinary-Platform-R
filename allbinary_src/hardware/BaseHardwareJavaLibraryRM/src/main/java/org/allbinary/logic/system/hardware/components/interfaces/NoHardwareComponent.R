# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.allbinary.logic.system.hardware.components.interfaces

NoHardwareComponent.jclass <- JR.newClass("NoHardwareComponent", function() JObject.jclass, function() list(HardwareComponentInterface.jclass),
    list(), FALSE)
NoHardwareComponent.jcell_instance <- NULL
NoHardwareComponent.jclinitDone <- FALSE
NoHardwareComponent.jclinit <- function() {
    if (!NoHardwareComponent.jclinitDone) {
        NoHardwareComponent.jclinitDone <<- TRUE
        NoHardwareComponent.jcell_instance <<- NoHardwareComponent.jnew_0()
    }
    invisible(NULL)
}
NoHardwareComponent.jstatic_instance <- function() { NoHardwareComponent.jclinit(); NoHardwareComponent.jcell_instance }
NoHardwareComponent.jsetstatic_instance <- function(jvalue) { NoHardwareComponent.jclinit(); NoHardwareComponent.jcell_instance <<- jvalue; invisible(jvalue) }

NoHardwareComponent.jfields <- function(this) {
    invisible(NULL)
}
NoHardwareComponent.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NoHardwareComponent.jfields(this)
    invisible(this)
}
NoHardwareComponent.jnew_0 <- function() { this <- JR.newObject(NoHardwareComponent.jclass); NoHardwareComponent.jinit_0(this); this }

NoHardwareComponent.jm_getInstance_0 <- function() {
        return(NoHardwareComponent.jstatic_instance())
}

NoHardwareComponent.jvm_compareTo_1 <- function(this, componentInterface) {
        if (JR.same(this, componentInterface)) {
            return(TRUE)
        }
        return(FALSE)
}
JR.defineMethod(NoHardwareComponent.jclass, "jm_compareTo_1", NoHardwareComponent.jvm_compareTo_1)

NoHardwareComponent.jvm_toString_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "NULL_STRING"))
}
JR.defineMethod(NoHardwareComponent.jclass, "jm_toString_0", NoHardwareComponent.jvm_toString_0)



