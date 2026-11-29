# 
# AllBinary Open License Version 1 
# Copyright (c) 2003 AllBinary 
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
# package org.allbinary.game.input

RTSPlayerLeftGameInputProcessor.jclass <- JR.newClass("RTSPlayerLeftGameInputProcessor", function() RTSPlayerGameInputProcessor.jclass, function() list(),
    list(), FALSE)
RTSPlayerLeftGameInputProcessor.jclinitDone <- FALSE
RTSPlayerLeftGameInputProcessor.jclinit <- function() {
    if (!RTSPlayerLeftGameInputProcessor.jclinitDone) {
        RTSPlayerLeftGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSPlayerLeftGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

RTSPlayerLeftGameInputProcessor.jinit_1 <- function(this, rtsPlayerGameInput) {
        RTSPlayerGameInputProcessor.jinit_1(this, rtsPlayerGameInput)
        RTSPlayerLeftGameInputProcessor.jfields(this)
    invisible(this)
}
RTSPlayerLeftGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(RTSPlayerLeftGameInputProcessor.jclass); RTSPlayerLeftGameInputProcessor.jinit_1(this, jp1); this }

RTSPlayerLeftGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$rtsPlayerGameInput, "jm_left_0")
}
JR.defineMethod(RTSPlayerLeftGameInputProcessor.jclass, "jm_processEvent_2", RTSPlayerLeftGameInputProcessor.jvm_processEvent_2)



