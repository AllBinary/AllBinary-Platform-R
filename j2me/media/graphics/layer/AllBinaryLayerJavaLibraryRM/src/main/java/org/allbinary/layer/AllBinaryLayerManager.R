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

AllBinaryLayerManager.jclass <- JR.newClass("AllBinaryLayerManager", function() LayerManager.jclass, function() list(),
    list(layerManagerEventHandler = NULL, createLayerManagerEvent = NULL, deleteLayerManagerEvent = NULL, basicLayerProcessorArray = NULL), FALSE)
AllBinaryLayerManager.jclinitDone <- FALSE
AllBinaryLayerManager.jclinit <- function() {
    if (!AllBinaryLayerManager.jclinitDone) {
        AllBinaryLayerManager.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AllBinaryLayerManager.jfields <- function(this) {
    this$layerManagerEventHandler <- LayerManagerEventHandler.jm_getInstance_0()
    this$createLayerManagerEvent <- LayerManagerEvent.jnew_2(this, JR.get(this$layerManagerEventHandler, "CREATE"))
    this$deleteLayerManagerEvent <- LayerManagerEvent.jnew_2(this, JR.get(this$layerManagerEventHandler, "DELETE"))
    this$basicLayerProcessorArray <- JR.newArray(NULL, 0)
    invisible(NULL)
}

AllBinaryLayerManager.jinit_0 <- function(this) {
        LayerManager.jinit_1(this, LayerManagerNoDebug.jm_getInstance_0())
        AllBinaryLayerManager.jfields(this)
    invisible(this)
}
AllBinaryLayerManager.jnew_0 <- function() { this <- JR.newObject(AllBinaryLayerManager.jclass); AllBinaryLayerManager.jinit_0(this); this }

AllBinaryLayerManager.jvm_getLayerProcessorArray_0 <- function(this) {
        return(this$basicLayerProcessorArray)
}
JR.defineMethod(AllBinaryLayerManager.jclass, "jm_getLayerProcessorArray_0", AllBinaryLayerManager.jvm_getLayerProcessorArray_0)

AllBinaryLayerManager.jvm_setLayerProcessorArray_1 <- function(this, layerProcessorArray) {
        this$basicLayerProcessorArray <- layerProcessorArray
}
JR.defineMethod(AllBinaryLayerManager.jclass, "jm_setLayerProcessorArray_1", AllBinaryLayerManager.jvm_setLayerProcessorArray_1)

AllBinaryLayerManager.jvm_log_0 <- function(this) {
        size <- JR.alength(this$basicLayerProcessorArray)
        {
            index <- 0
            while (index < size) {
            layerProcessorInterface <- JR.aget(this$basicLayerProcessorArray, index)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(AllBinaryLayerManager.jclass, "jm_log_0", AllBinaryLayerManager.jvm_log_0)

AllBinaryLayerManager.jvm_append_1 <- function(this, layerInterface) {
        if (!JR.send(this, "jm_contains_1", layerInterface)) {
            JR.send(this, "jm_appendProcessors_1", layerInterface)
            JR.sendSuper(AllBinaryLayerManager.jclass, this, "jm_append_1", layerInterface)
        }
}
JR.defineMethod(AllBinaryLayerManager.jclass, "jm_append_1", AllBinaryLayerManager.jvm_append_1)

AllBinaryLayerManager.jvm_appendAt_2 <- function(this, layerInterface, index) {
        if (!JR.send(this, "jm_contains_1", layerInterface)) {
            JR.send(this, "jm_appendProcessors_1", layerInterface)
            JR.sendSuper(AllBinaryLayerManager.jclass, this, "jm_appendAt_2", layerInterface, index)
        }
}
JR.defineMethod(AllBinaryLayerManager.jclass, "jm_appendAt_2", AllBinaryLayerManager.jvm_appendAt_2)

AllBinaryLayerManager.jvm_appendProcessors_1 <- function(this, layerInterface) {
        JR.send(this$createLayerManagerEvent, "jm_setLayerInterface_1", layerInterface)
        JR.send(this$layerManagerEventHandler, "jm_fireEvent_1", this$createLayerManagerEvent)
        layerProcessorInterface <- NULL
        {
            index <- JR.alength(this$basicLayerProcessorArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            layerProcessorInterface <- JR.aget(this$basicLayerProcessorArray, index)
            if (JR.send(layerProcessorInterface, "jm_isProcessorLayer_1", layerInterface)) {
                JR.send(JR.send(layerProcessorInterface, "jm_getLayerManager_0"), "jm_append_1", layerInterface)
            }
            }
        }
}
JR.defineMethod(AllBinaryLayerManager.jclass, "jm_appendProcessors_1", AllBinaryLayerManager.jvm_appendProcessors_1)

AllBinaryLayerManager.jvm_remove_1 <- function(this, layerInterface) {
        JR.send(this$deleteLayerManagerEvent, "jm_setLayerInterface_1", layerInterface)
        JR.send(this$layerManagerEventHandler, "jm_fireDeleteEvent_1", this$deleteLayerManagerEvent)
        layerProcessorInterface <- NULL
        {
            index <- JR.alength(this$basicLayerProcessorArray)
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            layerProcessorInterface <- JR.aget(this$basicLayerProcessorArray, index)
            JR.send(JR.send(layerProcessorInterface, "jm_getLayerManager_0"), "jm_remove_1", layerInterface)
            }
        }
        JR.sendSuper(AllBinaryLayerManager.jclass, this, "jm_remove_1", layerInterface)
}
JR.defineMethod(AllBinaryLayerManager.jclass, "jm_remove_1", AllBinaryLayerManager.jvm_remove_1)

AllBinaryLayerManager.jvm_process_0 <- function(this) {
        layerProcessorInterface <- NULL
        size <- JR.alength(this$basicLayerProcessorArray)
        {
            index <- 0
            while (index < size) {
            layerProcessorInterface <- JR.aget(this$basicLayerProcessorArray, index)
            JR.send(layerProcessorInterface, "jm_process_1", this)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(AllBinaryLayerManager.jclass, "jm_process_0", AllBinaryLayerManager.jvm_process_0)

AllBinaryLayerManager.jvm_cleanup_0 <- function(this) {
        layerProcessorInterface <- NULL
        size <- JR.alength(this$basicLayerProcessorArray)
        {
            index <- 0
            while (index < size) {
            layerProcessorInterface <- JR.aget(this$basicLayerProcessorArray, index)
            JR.send(JR.send(layerProcessorInterface, "jm_getLayerManager_0"), "jm_cleanup_0")
                index <- JR.i32(index + 1)
            }
        }
        JR.sendSuper(AllBinaryLayerManager.jclass, this, "jm_cleanup_0")
}
JR.defineMethod(AllBinaryLayerManager.jclass, "jm_cleanup_0", AllBinaryLayerManager.jvm_cleanup_0)



