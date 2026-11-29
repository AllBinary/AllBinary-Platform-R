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

RTSPlayerFireGameInputProcessor.jclass <- JR.newClass("RTSPlayerFireGameInputProcessor", function() RTSPlayerGameInputProcessor.jclass, function() list(),
    list(), FALSE)
RTSPlayerFireGameInputProcessor.jclinitDone <- FALSE
RTSPlayerFireGameInputProcessor.jclinit <- function() {
    if (!RTSPlayerFireGameInputProcessor.jclinitDone) {
        RTSPlayerFireGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSPlayerFireGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

RTSPlayerFireGameInputProcessor.jinit_1 <- function(this, rtsPlayerGameInput) {
        RTSPlayerGameInputProcessor.jinit_1(this, rtsPlayerGameInput)
        RTSPlayerFireGameInputProcessor.jfields(this)
    invisible(this)
}
RTSPlayerFireGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(RTSPlayerFireGameInputProcessor.jclass); RTSPlayerFireGameInputProcessor.jinit_1(this, jp1); this }

RTSPlayerFireGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$rtsPlayerGameInput, "jm_addForRemoval_1", gameKeyEvent)
}
JR.defineMethod(RTSPlayerFireGameInputProcessor.jclass, "jm_processEvent_2", RTSPlayerFireGameInputProcessor.jvm_processEvent_2)



