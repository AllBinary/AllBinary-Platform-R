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
# package org.allbinary.logic.system.os.solaris

SolarisOS.jclass <- JR.newClass("SolarisOS", function() GenericOperatingSystem.jclass, function() list(),
    list(), FALSE)
SolarisOS.jclinitDone <- FALSE
SolarisOS.jclinit <- function() {
    if (!SolarisOS.jclinitDone) {
        SolarisOS.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SolarisOS.jfields <- function(this) {
    invisible(NULL)
}

SolarisOS.jinit_0 <- function(this) {
    GenericOperatingSystem.jinit_0(this)
    SolarisOS.jfields(this)
        this$scalable <- TRUE
    invisible(this)
}
SolarisOS.jnew_0 <- function() { this <- JR.newObject(SolarisOS.jclass); SolarisOS.jinit_0(this); this }

SolarisOS.jvm_isAutoHide_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(SolarisOS.jclass, "jm_isAutoHide_0", SolarisOS.jvm_isAutoHide_0)



