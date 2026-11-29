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

DemoGameMidletEvent.jclass <- JR.newClass("DemoGameMidletEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(demoGameMidletState = NULL), FALSE)
DemoGameMidletEvent.jclinitDone <- FALSE
DemoGameMidletEvent.jclinit <- function() {
    if (!DemoGameMidletEvent.jclinitDone) {
        DemoGameMidletEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

DemoGameMidletEvent.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

DemoGameMidletEvent.jinit_2 <- function(this, anyType, demoGameMidletState) {
        AllBinaryEventObject.jinit_1(this, anyType)
        DemoGameMidletEvent.jfields(this)
        this$demoGameMidletState <- demoGameMidletState
    invisible(this)
}
DemoGameMidletEvent.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(DemoGameMidletEvent.jclass); DemoGameMidletEvent.jinit_2(this, jp1, jp2); this }

DemoGameMidletEvent.jvm_init_1 <- function(this, anyType) {
        JR.send(this, "jm_setSource_1", anyType)
}
JR.defineMethod(DemoGameMidletEvent.jclass, "jm_init_1", DemoGameMidletEvent.jvm_init_1)

DemoGameMidletEvent.jvm_setDemoGameMidletState_1 <- function(this, demoGameMidletState) {
        this$demoGameMidletState <- demoGameMidletState
}
JR.defineMethod(DemoGameMidletEvent.jclass, "jm_setDemoGameMidletState_1", DemoGameMidletEvent.jvm_setDemoGameMidletState_1)

DemoGameMidletEvent.jvm_getDemoGameMidletState_0 <- function(this) {
        return(this$demoGameMidletState)
}
JR.defineMethod(DemoGameMidletEvent.jclass, "jm_getDemoGameMidletState_0", DemoGameMidletEvent.jvm_getDemoGameMidletState_0)



