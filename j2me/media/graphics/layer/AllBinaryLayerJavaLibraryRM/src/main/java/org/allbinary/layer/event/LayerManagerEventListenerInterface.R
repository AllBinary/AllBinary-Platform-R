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
# package org.allbinary.layer.event

LayerManagerEventListenerInterface.jclass <- JR.newClass("LayerManagerEventListenerInterface", function() NULL, function() list(EventListenerInterface.jclass),
    list(), TRUE)
LayerManagerEventListenerInterface.jclinitDone <- FALSE
LayerManagerEventListenerInterface.jclinit <- function() {
    if (!LayerManagerEventListenerInterface.jclinitDone) {
        LayerManagerEventListenerInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(LayerManagerEventListenerInterface.jclass, "jm_onCreateLayerManagerEvent_1")
JR.declareMethod(LayerManagerEventListenerInterface.jclass, "jm_onDeleteLayerManagerEvent_1")



