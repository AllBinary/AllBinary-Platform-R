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
# package org.allbinary.logic.system.os.linux

LinuxOS.jclass <- JR.newClass("LinuxOS", function() GenericOperatingSystem.jclass, function() list(),
    list(), FALSE)
LinuxOS.jclinitDone <- FALSE
LinuxOS.jclinit <- function() {
    if (!LinuxOS.jclinitDone) {
        LinuxOS.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LinuxOS.jfields <- function(this) {
    invisible(NULL)
}

LinuxOS.jinit_0 <- function(this) {
    GenericOperatingSystem.jinit_0(this)
    LinuxOS.jfields(this)
        this$scalable <- TRUE
    invisible(this)
}
LinuxOS.jnew_0 <- function() { this <- JR.newObject(LinuxOS.jclass); LinuxOS.jinit_0(this); this }

LinuxOS.jvm_isAutoHide_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(LinuxOS.jclass, "jm_isAutoHide_0", LinuxOS.jvm_isAutoHide_0)



