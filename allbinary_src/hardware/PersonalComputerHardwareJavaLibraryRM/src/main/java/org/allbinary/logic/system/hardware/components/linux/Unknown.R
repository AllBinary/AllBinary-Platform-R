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

#import org.allbinary.logic.system.hardware.components.interfaces.MediaInterface;
Unknown.jclass <- JR.newClass("Unknown", function() JObject.jclass, function() list(HardwareComponentInterface.jclass),
    list(data = NULL), FALSE)
Unknown.jclinitDone <- FALSE
Unknown.jclinit <- function() {
    if (!Unknown.jclinitDone) {
        Unknown.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Unknown.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Unknown.jinit_1 <- function(this, data) {
    JObject.jinit_0(this)
    Unknown.jfields(this)
        this$data <- data
    invisible(this)
}
Unknown.jnew_1 <- function(jp1) { this <- JR.newObject(Unknown.jclass); Unknown.jinit_1(this, jp1); this }

Unknown.jvm_compareTo_1 <- function(this, componentInterface) {
        return(TRUE)
}
JR.defineMethod(Unknown.jclass, "jm_compareTo_1", Unknown.jvm_compareTo_1)

Unknown.jvm_toString_0 <- function(this) {
        return(this$data)
}
JR.defineMethod(Unknown.jclass, "jm_toString_0", Unknown.jvm_toString_0)



