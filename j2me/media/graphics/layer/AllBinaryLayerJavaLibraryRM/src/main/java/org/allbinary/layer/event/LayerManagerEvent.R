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

LayerManagerEvent.jclass <- JR.newClass("LayerManagerEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(layerInterface = NULL, crud = NULL), FALSE)
LayerManagerEvent.jclinitDone <- FALSE
LayerManagerEvent.jclinit <- function() {
    if (!LayerManagerEvent.jclinitDone) {
        LayerManagerEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LayerManagerEvent.jfields <- function(this) {
    this$layerInterface <- AllBinaryLayer.jstatic_NULL_ALLBINARY_LAYER()
    invisible(NULL)
    invisible(NULL)
}

LayerManagerEvent.jinit_2 <- function(this, layerManager, crud) {
        AllBinaryEventObject.jinit_1(this, layerManager)
        LayerManagerEvent.jfields(this)
        this$crud <- crud
    invisible(this)
}
LayerManagerEvent.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(LayerManagerEvent.jclass); LayerManagerEvent.jinit_2(this, jp1, jp2); this }

LayerManagerEvent.jvm_getLayerInterface_0 <- function(this) {
        return(this$layerInterface)
}
JR.defineMethod(LayerManagerEvent.jclass, "jm_getLayerInterface_0", LayerManagerEvent.jvm_getLayerInterface_0)

LayerManagerEvent.jvm_setLayerInterface_1 <- function(this, layerInterface) {
        this$layerInterface <- layerInterface
}
JR.defineMethod(LayerManagerEvent.jclass, "jm_setLayerInterface_1", LayerManagerEvent.jvm_setLayerInterface_1)

LayerManagerEvent.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "LayerManagerEvent: \n")
        JR.send(stringBuffer, "jm_append_1", "LayerInterface: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getLayerInterface_0")))
        JR.send(stringBuffer, "jm_append_1", "\nCRUD: ")
        JR.send(stringBuffer, "jm_append_1", this$crud)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(LayerManagerEvent.jclass, "jm_toString_0", LayerManagerEvent.jvm_toString_0)



