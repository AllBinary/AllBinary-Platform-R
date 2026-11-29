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

LayerProcessor.jclass <- JR.newClass("LayerProcessor", function() JObject.jclass, function() list(LayerProcessorInterface.jclass),
    list(commonStrings = NULL, layerManager = NULL), FALSE)
LayerProcessor.jclinitDone <- FALSE
LayerProcessor.jclinit <- function() {
    if (!LayerProcessor.jclinitDone) {
        LayerProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LayerProcessor.jfields <- function(this) {
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

LayerProcessor.jinit_1 <- function(this, layerManager) {
    JObject.jinit_0(this)
    LayerProcessor.jfields(this)
        this$layerManager <- layerManager
    invisible(this)
}
LayerProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(LayerProcessor.jclass); LayerProcessor.jinit_1(this, jp1); this }

LayerProcessor.jvm_processAt_3 <- function(this, allBinaryLayerManager, layerInterface, index) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(LayerProcessor.jclass, "jm_processAt_3", LayerProcessor.jvm_processAt_3)

LayerProcessor.jvm_isProcessorLayer_1 <- function(this, layerInterface) {
        JR.throw(Exception.jnew_1(JR.get(this$commonStrings, "NOT_IMPLEMENTED")))
}
JR.defineMethod(LayerProcessor.jclass, "jm_isProcessorLayer_1", LayerProcessor.jvm_isProcessorLayer_1)

LayerProcessor.jvm_getLayerManager_0 <- function(this) {
        return(this$layerManager)
}
JR.defineMethod(LayerProcessor.jclass, "jm_getLayerManager_0", LayerProcessor.jvm_getLayerManager_0)

LayerProcessor.jvm_process_1 <- function(this, allBinaryLayerManager) {
        layerManager <- JR.send(this, "jm_getLayerManager_0")
        size <- JR.send(layerManager, "jm_getSize_0")
        {
            index <- 0
            while (index < size) {
            JR.send(this, "jm_processAt_3", allBinaryLayerManager, JR.send(layerManager, "jm_getLayerAt_1", index), index)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(LayerProcessor.jclass, "jm_process_1", LayerProcessor.jvm_process_1)



