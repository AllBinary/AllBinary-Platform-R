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

Video.jclass <- JR.newClass("Video", function() JObject.jclass, function() list(HardwareComponentInterface.jclass, VideoInterface.jclass),
    list(data = NULL), FALSE)
Video.jclinitDone <- FALSE
Video.jclinit <- function() {
    if (!Video.jclinitDone) {
        Video.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Video.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Video.jinit_1 <- function(this, data) {
    JObject.jinit_0(this)
    Video.jfields(this)
        this$data <- data
    invisible(this)
}
Video.jnew_1 <- function(jp1) { this <- JR.newObject(Video.jclass); Video.jinit_1(this, jp1); this }

Video.jvm_compareTo_1 <- function(this, componentInterface) {
        return(TRUE)
}
JR.defineMethod(Video.jclass, "jm_compareTo_1", Video.jvm_compareTo_1)

Video.jvm_toString_0 <- function(this) {
        return(this$data)
}
JR.defineMethod(Video.jclass, "jm_toString_0", Video.jvm_toString_0)



