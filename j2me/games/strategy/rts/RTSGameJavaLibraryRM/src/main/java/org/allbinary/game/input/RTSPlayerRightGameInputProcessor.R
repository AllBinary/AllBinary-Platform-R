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

RTSPlayerRightGameInputProcessor.jclass <- JR.newClass("RTSPlayerRightGameInputProcessor", function() RTSPlayerGameInputProcessor.jclass, function() list(),
    list(), FALSE)
RTSPlayerRightGameInputProcessor.jclinitDone <- FALSE
RTSPlayerRightGameInputProcessor.jclinit <- function() {
    if (!RTSPlayerRightGameInputProcessor.jclinitDone) {
        RTSPlayerRightGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSPlayerRightGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

RTSPlayerRightGameInputProcessor.jinit_1 <- function(this, rtsPlayerGameInput) {
        RTSPlayerGameInputProcessor.jinit_1(this, rtsPlayerGameInput)
        RTSPlayerRightGameInputProcessor.jfields(this)
    invisible(this)
}
RTSPlayerRightGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(RTSPlayerRightGameInputProcessor.jclass); RTSPlayerRightGameInputProcessor.jinit_1(this, jp1); this }

RTSPlayerRightGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$rtsPlayerGameInput, "jm_right_0")
}
JR.defineMethod(RTSPlayerRightGameInputProcessor.jclass, "jm_processEvent_2", RTSPlayerRightGameInputProcessor.jvm_processEvent_2)



