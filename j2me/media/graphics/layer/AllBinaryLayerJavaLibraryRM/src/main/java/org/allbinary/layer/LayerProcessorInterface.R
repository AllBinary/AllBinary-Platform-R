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
# package org.allbinary.layer

LayerProcessorInterface.jclass <- JR.newClass("LayerProcessorInterface", function() NULL, function() list(BasicLayerProcessorInterface.jclass),
    list(), TRUE)
LayerProcessorInterface.jclinitDone <- FALSE
LayerProcessorInterface.jclinit <- function() {
    if (!LayerProcessorInterface.jclinitDone) {
        LayerProcessorInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(LayerProcessorInterface.jclass, "jm_getLayerManager_0")
JR.declareMethod(LayerProcessorInterface.jclass, "jm_processAt_3")
JR.declareMethod(LayerProcessorInterface.jclass, "jm_isProcessorLayer_1")



