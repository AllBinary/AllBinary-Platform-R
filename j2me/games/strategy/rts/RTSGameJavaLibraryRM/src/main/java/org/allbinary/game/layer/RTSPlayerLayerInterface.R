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
# package org.allbinary.game.layer

RTSPlayerLayerInterface.jclass <- JR.newClass("RTSPlayerLayerInterface", function() NULL, function() list(GameNotificationHudCompositeInterface.jclass, BuildMenuCompositeInterface.jclass, PlayerGameInputCompositeInterface.jclass, DestroyedEventListenerInterface.jclass, TickableInterface.jclass, PathFindingLayerInterface.jclass),
    list(), TRUE)
RTSPlayerLayerInterface.jclinitDone <- FALSE
RTSPlayerLayerInterface.jclinit <- function() {
    if (!RTSPlayerLayerInterface.jclinitDone) {
        RTSPlayerLayerInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(RTSPlayerLayerInterface.jclass, "jm_getCapital_0")
JR.declareMethod(RTSPlayerLayerInterface.jclass, "jm_getRTSFormInput_0")
JR.declareMethod(RTSPlayerLayerInterface.jclass, "jm_add_1")
JR.declareMethod(RTSPlayerLayerInterface.jclass, "jm_getPlayerOwnedRTSLayers_0")
JR.declareMethod(RTSPlayerLayerInterface.jclass, "jm_implmentsArtificialIntelligenceCompositeInterface_0")



