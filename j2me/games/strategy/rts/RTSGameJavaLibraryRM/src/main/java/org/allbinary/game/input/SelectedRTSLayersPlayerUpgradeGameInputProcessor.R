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

SelectedRTSLayersPlayerUpgradeGameInputProcessor.jclass <- JR.newClass("SelectedRTSLayersPlayerUpgradeGameInputProcessor", function() SelectedRTSLayersPlayerGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SelectedRTSLayersPlayerUpgradeGameInputProcessor.jclinitDone <- FALSE
SelectedRTSLayersPlayerUpgradeGameInputProcessor.jclinit <- function() {
    if (!SelectedRTSLayersPlayerUpgradeGameInputProcessor.jclinitDone) {
        SelectedRTSLayersPlayerUpgradeGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SelectedRTSLayersPlayerUpgradeGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SelectedRTSLayersPlayerUpgradeGameInputProcessor.jinit_1 <- function(this, selectedRTSLayersPlayerGameInput) {
        SelectedRTSLayersPlayerGameInputProcessor.jinit_1(this, selectedRTSLayersPlayerGameInput)
        SelectedRTSLayersPlayerUpgradeGameInputProcessor.jfields(this)
    invisible(this)
}
SelectedRTSLayersPlayerUpgradeGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SelectedRTSLayersPlayerUpgradeGameInputProcessor.jclass); SelectedRTSLayersPlayerUpgradeGameInputProcessor.jinit_1(this, jp1); this }

SelectedRTSLayersPlayerUpgradeGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$selectedRTSLayersPlayerGameInput, "jm_upgrade_0")
}
JR.defineMethod(SelectedRTSLayersPlayerUpgradeGameInputProcessor.jclass, "jm_processEvent_2", SelectedRTSLayersPlayerUpgradeGameInputProcessor.jvm_processEvent_2)



