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

SelectedRTSLayersPlayerDowngradeGameInputProcessor.jclass <- JR.newClass("SelectedRTSLayersPlayerDowngradeGameInputProcessor", function() SelectedRTSLayersPlayerGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SelectedRTSLayersPlayerDowngradeGameInputProcessor.jclinitDone <- FALSE
SelectedRTSLayersPlayerDowngradeGameInputProcessor.jclinit <- function() {
    if (!SelectedRTSLayersPlayerDowngradeGameInputProcessor.jclinitDone) {
        SelectedRTSLayersPlayerDowngradeGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SelectedRTSLayersPlayerDowngradeGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SelectedRTSLayersPlayerDowngradeGameInputProcessor.jinit_1 <- function(this, selectedRTSLayersPlayerGameInput) {
        SelectedRTSLayersPlayerGameInputProcessor.jinit_1(this, selectedRTSLayersPlayerGameInput)
        SelectedRTSLayersPlayerDowngradeGameInputProcessor.jfields(this)
    invisible(this)
}
SelectedRTSLayersPlayerDowngradeGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SelectedRTSLayersPlayerDowngradeGameInputProcessor.jclass); SelectedRTSLayersPlayerDowngradeGameInputProcessor.jinit_1(this, jp1); this }

SelectedRTSLayersPlayerDowngradeGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$selectedRTSLayersPlayerGameInput, "jm_downgrade_0")
}
JR.defineMethod(SelectedRTSLayersPlayerDowngradeGameInputProcessor.jclass, "jm_processEvent_2", SelectedRTSLayersPlayerDowngradeGameInputProcessor.jvm_processEvent_2)



