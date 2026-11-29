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

SelectedRTSLayersPlayerGameInputProcessor.jclass <- JR.newClass("SelectedRTSLayersPlayerGameInputProcessor", function() GameInputProcessor.jclass, function() list(),
    list(selectedRTSLayersPlayerGameInput = NULL), FALSE)
SelectedRTSLayersPlayerGameInputProcessor.jclinitDone <- FALSE
SelectedRTSLayersPlayerGameInputProcessor.jclinit <- function() {
    if (!SelectedRTSLayersPlayerGameInputProcessor.jclinitDone) {
        SelectedRTSLayersPlayerGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SelectedRTSLayersPlayerGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SelectedRTSLayersPlayerGameInputProcessor.jinit_1 <- function(this, selectedRTSLayersPlayerGameInput) {
    GameInputProcessor.jinit_0(this)
    SelectedRTSLayersPlayerGameInputProcessor.jfields(this)
        this$selectedRTSLayersPlayerGameInput <- selectedRTSLayersPlayerGameInput
    invisible(this)
}
SelectedRTSLayersPlayerGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SelectedRTSLayersPlayerGameInputProcessor.jclass); SelectedRTSLayersPlayerGameInputProcessor.jinit_1(this, jp1); this }



