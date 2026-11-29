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

LicensedDemoSetupFactory.jclass <- JR.newClass("LicensedDemoSetupFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
LicensedDemoSetupFactory.jclinitDone <- FALSE
LicensedDemoSetupFactory.jclinit <- function() {
    if (!LicensedDemoSetupFactory.jclinitDone) {
        LicensedDemoSetupFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LicensedDemoSetupFactory.jfields <- function(this) {
    invisible(NULL)
}
LicensedDemoSetupFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LicensedDemoSetupFactory.jfields(this)
    invisible(this)
}
LicensedDemoSetupFactory.jnew_0 <- function() { this <- JR.newObject(LicensedDemoSetupFactory.jclass); LicensedDemoSetupFactory.jinit_0(this); this }

LicensedDemoSetupFactory.jvm_getInstance_0 <- function(this) {
        return(DemoSetup.jnew_0())
}
JR.defineMethod(LicensedDemoSetupFactory.jclass, "jm_getInstance_0", LicensedDemoSetupFactory.jvm_getInstance_0)



