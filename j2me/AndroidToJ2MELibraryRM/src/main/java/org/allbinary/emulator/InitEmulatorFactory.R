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
# package org.allbinary.emulator

InitEmulatorFactory.jclass <- JR.newClass("InitEmulatorFactory", function() JObject.jclass, function() list(),
    list(initEmulator = FALSE), FALSE)
InitEmulatorFactory.jcell_instance <- NULL
InitEmulatorFactory.jclinitDone <- FALSE
InitEmulatorFactory.jclinit <- function() {
    if (!InitEmulatorFactory.jclinitDone) {
        InitEmulatorFactory.jclinitDone <<- TRUE
        InitEmulatorFactory.jcell_instance <<- InitEmulatorFactory.jnew_0()
    }
    invisible(NULL)
}
InitEmulatorFactory.jstatic_instance <- function() { InitEmulatorFactory.jclinit(); InitEmulatorFactory.jcell_instance }
InitEmulatorFactory.jsetstatic_instance <- function(jvalue) { InitEmulatorFactory.jclinit(); InitEmulatorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

InitEmulatorFactory.jfields <- function(this) {
    this$initEmulator <- FALSE
    invisible(NULL)
}
InitEmulatorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InitEmulatorFactory.jfields(this)
    invisible(this)
}
InitEmulatorFactory.jnew_0 <- function() { this <- JR.newObject(InitEmulatorFactory.jclass); InitEmulatorFactory.jinit_0(this); this }

InitEmulatorFactory.jm_getInstance_0 <- function() {
        return(InitEmulatorFactory.jstatic_instance())
}

InitEmulatorFactory.jvm_setInitEmulator_1 <- function(this, initEmulator) {
        this$initEmulator <- initEmulator
}
JR.defineMethod(InitEmulatorFactory.jclass, "jm_setInitEmulator_1", InitEmulatorFactory.jvm_setInitEmulator_1)

InitEmulatorFactory.jvm_isInitEmulator_0 <- function(this) {
        return(this$initEmulator)
}
JR.defineMethod(InitEmulatorFactory.jclass, "jm_isInitEmulator_0", InitEmulatorFactory.jvm_isInitEmulator_0)



