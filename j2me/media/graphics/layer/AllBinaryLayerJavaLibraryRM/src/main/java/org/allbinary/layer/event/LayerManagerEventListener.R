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

LayerManagerEventListener.jclass <- JR.newClass("LayerManagerEventListener", function() JObject.jclass, function() list(LayerManagerEventListenerInterface.jclass),
    list(), FALSE)
LayerManagerEventListener.jclinitDone <- FALSE
LayerManagerEventListener.jclinit <- function() {
    if (!LayerManagerEventListener.jclinitDone) {
        LayerManagerEventListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LayerManagerEventListener.jfields <- function(this) {
    invisible(NULL)
}
LayerManagerEventListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LayerManagerEventListener.jfields(this)
    invisible(this)
}
LayerManagerEventListener.jnew_0 <- function() { this <- JR.newObject(LayerManagerEventListener.jclass); LayerManagerEventListener.jinit_0(this); this }

LayerManagerEventListener.jvm_onEvent_1 <- function(this, eventObject) {
}
JR.defineMethod(LayerManagerEventListener.jclass, "jm_onEvent_1", LayerManagerEventListener.jvm_onEvent_1)

LayerManagerEventListener.jvm_onCreateLayerManagerEvent_1 <- function(this, layerManagerEvent) {
}
JR.defineMethod(LayerManagerEventListener.jclass, "jm_onCreateLayerManagerEvent_1", LayerManagerEventListener.jvm_onCreateLayerManagerEvent_1)

LayerManagerEventListener.jvm_onDeleteLayerManagerEvent_1 <- function(this, layerManagerEvent) {
}
JR.defineMethod(LayerManagerEventListener.jclass, "jm_onDeleteLayerManagerEvent_1", LayerManagerEventListener.jvm_onDeleteLayerManagerEvent_1)



