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

Media.jclass <- JR.newClass("Media", function() JObject.jclass, function() list(HardwareComponentInterface.jclass, MediaInterface.jclass),
    list(data = NULL), FALSE)
Media.jclinitDone <- FALSE
Media.jclinit <- function() {
    if (!Media.jclinitDone) {
        Media.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Media.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Media.jinit_1 <- function(this, data) {
    JObject.jinit_0(this)
    Media.jfields(this)
        this$data <- data
    invisible(this)
}
Media.jnew_1 <- function(jp1) { this <- JR.newObject(Media.jclass); Media.jinit_1(this, jp1); this }

Media.jvm_compareTo_1 <- function(this, componentInterface) {
        return(TRUE)
}
JR.defineMethod(Media.jclass, "jm_compareTo_1", Media.jvm_compareTo_1)

Media.jvm_toString_0 <- function(this) {
        return(this$data)
}
JR.defineMethod(Media.jclass, "jm_toString_0", Media.jvm_toString_0)



