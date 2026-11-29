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

DemoSetup.jclass <- JR.newClass("DemoSetup", function() JObject.jclass, function() list(),
    list(), FALSE)
DemoSetup.jclinitDone <- FALSE
DemoSetup.jclinit <- function() {
    if (!DemoSetup.jclinitDone) {
        DemoSetup.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DemoSetup.jfields <- function(this) {
    invisible(NULL)
}
DemoSetup.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DemoSetup.jfields(this)
    invisible(this)
}
DemoSetup.jnew_0 <- function() { this <- JR.newObject(DemoSetup.jclass); DemoSetup.jinit_0(this); this }

DemoSetup.jvm_init_1 <- function(this, gameMidlet) {
}
JR.defineMethod(DemoSetup.jclass, "jm_init_1", DemoSetup.jvm_init_1)



