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

RTSPlayerGameInputProcessor.jclass <- JR.newClass("RTSPlayerGameInputProcessor", function() GameInputProcessor.jclass, function() list(),
    list(rtsPlayerGameInput = NULL), FALSE)
RTSPlayerGameInputProcessor.jclinitDone <- FALSE
RTSPlayerGameInputProcessor.jclinit <- function() {
    if (!RTSPlayerGameInputProcessor.jclinitDone) {
        RTSPlayerGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RTSPlayerGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

RTSPlayerGameInputProcessor.jinit_1 <- function(this, rtsPlayerGameInput) {
    GameInputProcessor.jinit_0(this)
    RTSPlayerGameInputProcessor.jfields(this)
        this$rtsPlayerGameInput <- rtsPlayerGameInput
    invisible(this)
}
RTSPlayerGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(RTSPlayerGameInputProcessor.jclass); RTSPlayerGameInputProcessor.jinit_1(this, jp1); this }



