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
# package org.allbinary.game.midlet

LicenseCheckRunnableFactory.jclass <- JR.newClass("LicenseCheckRunnableFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
LicenseCheckRunnableFactory.jclinitDone <- FALSE
LicenseCheckRunnableFactory.jclinit <- function() {
    if (!LicenseCheckRunnableFactory.jclinitDone) {
        LicenseCheckRunnableFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LicenseCheckRunnableFactory.jfields <- function(this) {
    invisible(NULL)
}
LicenseCheckRunnableFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicenseCheckRunnableFactory.jfields(this)
    invisible(this)
}
LicenseCheckRunnableFactory.jnew_0 <- function() { this <- JR.newObject(LicenseCheckRunnableFactory.jclass); LicenseCheckRunnableFactory.jinit_0(this); this }

LicenseCheckRunnableFactory.jvm_getInstance_1 <- function(this, specialDemoGameMidlet) {
        return(NullABRunnable.jm_getInstance_0())
}
JR.defineMethod(LicenseCheckRunnableFactory.jclass, "jm_getInstance_1", LicenseCheckRunnableFactory.jvm_getInstance_1)



