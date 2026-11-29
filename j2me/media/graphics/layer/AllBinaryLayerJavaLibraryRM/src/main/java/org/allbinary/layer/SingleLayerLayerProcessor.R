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

SingleLayerLayerProcessor.jclass <- JR.newClass("SingleLayerLayerProcessor", function() LayerProcessor.jclass, function() list(),
    list(), FALSE)
SingleLayerLayerProcessor.jclinitDone <- FALSE
SingleLayerLayerProcessor.jclinit <- function() {
    if (!SingleLayerLayerProcessor.jclinitDone) {
        SingleLayerLayerProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SingleLayerLayerProcessor.jfields <- function(this) {
    invisible(NULL)
}

SingleLayerLayerProcessor.jinit_0 <- function(this) {
        LayerProcessor.jinit_1(this, SingleLayerLayerManager.jnew_0())
        SingleLayerLayerProcessor.jfields(this)
    invisible(this)
}
SingleLayerLayerProcessor.jnew_0 <- function() { this <- JR.newObject(SingleLayerLayerProcessor.jclass); SingleLayerLayerProcessor.jinit_0(this); this }

SingleLayerLayerProcessor.jvm_process_1 <- function(this, allBinaryLayerManager) {
        layerManager <- JR.send(this, "jm_getLayerManager_0")
        JR.send(this, "jm_processAt_3", allBinaryLayerManager, JR.send(layerManager, "jm_getLayerAt_1", 0), 0)
}
JR.defineMethod(SingleLayerLayerProcessor.jclass, "jm_process_1", SingleLayerLayerProcessor.jvm_process_1)



