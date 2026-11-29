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
# package org.allbinary.logic.system.os.windows

WindowsOS.jclass <- JR.newClass("WindowsOS", function() GenericOperatingSystem.jclass, function() list(),
    list(), FALSE)
WindowsOS.jclinitDone <- FALSE
WindowsOS.jclinit <- function() {
    if (!WindowsOS.jclinitDone) {
        WindowsOS.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WindowsOS.jfields <- function(this) {
    invisible(NULL)
}

WindowsOS.jinit_0 <- function(this) {
    GenericOperatingSystem.jinit_0(this)
    WindowsOS.jfields(this)
        this$scalable <- TRUE
    invisible(this)
}
WindowsOS.jnew_0 <- function() { this <- JR.newObject(WindowsOS.jclass); WindowsOS.jinit_0(this); this }

WindowsOS.jvm_isAutoHide_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(WindowsOS.jclass, "jm_isAutoHide_0", WindowsOS.jvm_isAutoHide_0)



