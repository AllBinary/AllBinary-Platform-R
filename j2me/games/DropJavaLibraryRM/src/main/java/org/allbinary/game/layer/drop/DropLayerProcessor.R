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
# package org.allbinary.game.layer.drop

DropLayerProcessor.jclass <- JR.newClass("DropLayerProcessor", function() BasicLayerProcessor.jclass, function() list(),
    list(), FALSE)
DropLayerProcessor.jcell_LAYER_PROCESSOR <- NULL
DropLayerProcessor.jclinitDone <- FALSE
DropLayerProcessor.jclinit <- function() {
    if (!DropLayerProcessor.jclinitDone) {
        DropLayerProcessor.jclinitDone <<- TRUE
        DropLayerProcessor.jcell_LAYER_PROCESSOR <<- DropLayerProcessor.jnew_0()
    }
    invisible(NULL)
}
DropLayerProcessor.jstatic_LAYER_PROCESSOR <- function() { DropLayerProcessor.jclinit(); DropLayerProcessor.jcell_LAYER_PROCESSOR }
DropLayerProcessor.jsetstatic_LAYER_PROCESSOR <- function(jvalue) { DropLayerProcessor.jclinit(); DropLayerProcessor.jcell_LAYER_PROCESSOR <<- jvalue; invisible(jvalue) }

DropLayerProcessor.jfields <- function(this) {
    invisible(NULL)
}

DropLayerProcessor.jinit_0 <- function(this) {
    BasicLayerProcessor.jinit_0(this)
    DropLayerProcessor.jfields(this)
    invisible(this)
}
DropLayerProcessor.jnew_0 <- function() { this <- JR.newObject(DropLayerProcessor.jclass); DropLayerProcessor.jinit_0(this); this }

DropLayerProcessor.jm_getInstance_0 <- function() {
        return(DropLayerProcessor.jstatic_LAYER_PROCESSOR())
}

DropLayerProcessor.jvm_process_1 <- function(this, allBinaryLayerManager) {
        list <- JR.send(this, "jm_getList_0")
        size <- JR.send(list, "jm_size_0")
        layerInterface <- NULL
        dropLayerInterface <- NULL
        {
            index <- 0
            while (index < size) {
            layerInterface <- JR.aget(JR.get(list, "objectArray"), index)
            dropLayerInterface <- layerInterface
            layerInterface <- JR.send(dropLayerInterface, "jm_getDroppedLayer_0")
            JR.send(allBinaryLayerManager, "jm_append_1", layerInterface)
                index <- JR.i32(index + 1)
            }
        }
        JR.send(list, "jm_clear_0")
}
JR.defineMethod(DropLayerProcessor.jclass, "jm_process_1", DropLayerProcessor.jvm_process_1)



