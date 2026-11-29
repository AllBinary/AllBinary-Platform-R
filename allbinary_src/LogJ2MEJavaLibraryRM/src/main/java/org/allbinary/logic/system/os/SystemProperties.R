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
# package org.allbinary.logic.system.os

#ActualPlatform
SystemProperties.jclass <- JR.newClass("SystemProperties", function() JObject.jclass, function() list(),
    list(OS_NAME = NULL, OS_ARCH = NULL, OS_VERSION = NULL, USER_HOME = NULL), FALSE)
SystemProperties.jcell_instance <- NULL
SystemProperties.jclinitDone <- FALSE
SystemProperties.jclinit <- function() {
    if (!SystemProperties.jclinitDone) {
        SystemProperties.jclinitDone <<- TRUE
        SystemProperties.jcell_instance <<- SystemProperties.jnew_0()
    }
    invisible(NULL)
}
SystemProperties.jstatic_instance <- function() { SystemProperties.jclinit(); SystemProperties.jcell_instance }
SystemProperties.jsetstatic_instance <- function(jvalue) { SystemProperties.jclinit(); SystemProperties.jcell_instance <<- jvalue; invisible(jvalue) }

SystemProperties.jfields <- function(this) {
    this$OS_NAME <- "os.name"
    this$OS_ARCH <- "os.arch"
    this$OS_VERSION <- "os.version"
    this$USER_HOME <- "user.home"
    invisible(NULL)
}

SystemProperties.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SystemProperties.jfields(this)
    invisible(this)
}
SystemProperties.jnew_0 <- function() { this <- JR.newObject(SystemProperties.jclass); SystemProperties.jinit_0(this); this }

SystemProperties.jm_getInstance_0 <- function() {
        return(SystemProperties.jstatic_instance())
}

SystemProperties.jvm_getName_0 <- function(this) {
        return(System.jm_getProperty_1(this$OS_NAME))
}
JR.defineMethod(SystemProperties.jclass, "jm_getName_0", SystemProperties.jvm_getName_0)

SystemProperties.jvm_getArch_0 <- function(this) {
        return(System.jm_getProperty_1(this$OS_ARCH))
}
JR.defineMethod(SystemProperties.jclass, "jm_getArch_0", SystemProperties.jvm_getArch_0)

SystemProperties.jvm_getVersion_0 <- function(this) {
        return(System.jm_getProperty_1(this$OS_VERSION))
}
JR.defineMethod(SystemProperties.jclass, "jm_getVersion_0", SystemProperties.jvm_getVersion_0)

SystemProperties.jvm_getUserHomePath_0 <- function(this) {
        return(System.jm_getProperty_1(this$USER_HOME))
}
JR.defineMethod(SystemProperties.jclass, "jm_getUserHomePath_0", SystemProperties.jvm_getUserHomePath_0)



