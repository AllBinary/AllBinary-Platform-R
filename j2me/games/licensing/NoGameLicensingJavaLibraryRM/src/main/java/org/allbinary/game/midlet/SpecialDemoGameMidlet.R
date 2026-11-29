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
# package org.allbinary.game.midlet

SpecialDemoGameMidlet.jclass <- JR.newClass("SpecialDemoGameMidlet", function() DemoGameMidlet.jclass, function() list(),
    list(), FALSE)
SpecialDemoGameMidlet.jclinitDone <- FALSE
SpecialDemoGameMidlet.jclinit <- function() {
    if (!SpecialDemoGameMidlet.jclinitDone) {
        SpecialDemoGameMidlet.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialDemoGameMidlet.jfields <- function(this) {
    invisible(NULL)
}

SpecialDemoGameMidlet.jinit_4 <- function(this, clientInformationFactory, licenseLoadingType, demoSetupFactory, licenseCheckRunnableFactory) {
        DemoGameMidlet.jinit_1(this, clientInformationFactory)
        SpecialDemoGameMidlet.jfields(this)
    invisible(this)
}
SpecialDemoGameMidlet.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(SpecialDemoGameMidlet.jclass); SpecialDemoGameMidlet.jinit_4(this, jp1, jp2, jp3, jp4); this }

SpecialDemoGameMidlet.jvm_initView_0 <- function(this) {
}
JR.defineMethod(SpecialDemoGameMidlet.jclass, "jm_initView_0", SpecialDemoGameMidlet.jvm_initView_0)

SpecialDemoGameMidlet.jvm_preInit_0 <- function(this) {
        JR.send(LicenseServerInitFileUtil.jnew_0(), "jm_init_0")
}
JR.defineMethod(SpecialDemoGameMidlet.jclass, "jm_preInit_0", SpecialDemoGameMidlet.jvm_preInit_0)



