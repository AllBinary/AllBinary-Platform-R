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
# package org.allbinary.game.combat.destroy

DestroyedLayerProcessor.jclass <- JR.newClass("DestroyedLayerProcessor", function() BasicLayerProcessor.jclass, function() list(),
    list(), FALSE)
DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR <- NULL
DestroyedLayerProcessor.jclinitDone <- FALSE
DestroyedLayerProcessor.jclinit <- function() {
    if (!DestroyedLayerProcessor.jclinitDone) {
        DestroyedLayerProcessor.jclinitDone <<- TRUE
        DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR <<- BasicLayerProcessor.jstatic_NULL_LAYER_PROCESSOR()
    }
    invisible(NULL)
}
DestroyedLayerProcessor.jstatic_DESTROYED_LAYER_PROCESSOR <- function() { DestroyedLayerProcessor.jclinit(); DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR }
DestroyedLayerProcessor.jsetstatic_DESTROYED_LAYER_PROCESSOR <- function(jvalue) { DestroyedLayerProcessor.jclinit(); DestroyedLayerProcessor.jcell_DESTROYED_LAYER_PROCESSOR <<- jvalue; invisible(jvalue) }

DestroyedLayerProcessor.jfields <- function(this) {
    invisible(NULL)
}

DestroyedLayerProcessor.jinit_0 <- function(this) {
    BasicLayerProcessor.jinit_0(this)
    DestroyedLayerProcessor.jfields(this)
    invisible(this)
}
DestroyedLayerProcessor.jnew_0 <- function() { this <- JR.newObject(DestroyedLayerProcessor.jclass); DestroyedLayerProcessor.jinit_0(this); this }

DestroyedLayerProcessor.jm_init_0 <- function() {
        DestroyedLayerProcessor.jsetstatic_DESTROYED_LAYER_PROCESSOR(DestroyedLayerProcessor.jnew_0())
}

DestroyedLayerProcessor.jm_getInstance_0 <- function() {
        return(DestroyedLayerProcessor.jstatic_DESTROYED_LAYER_PROCESSOR())
}

DestroyedLayerProcessor.jvm_process_1 <- function(this, allBinaryLayerManager) {
        list <- JR.send(this, "jm_getList_0")
        size <- JR.send(list, "jm_size_0")
        destroyedEventHandler <- DestroyedEventHandler.jm_getInstance_0()
        destroyEventCircularStaticPool <- DestroyEventCircularStaticPool.jm_getInstance_0()
        destroyedEvent <- NULL
        layerInterface <- NULL
        {
            index <- 0
            while (index < size) {
            layerInterfaceCanBeNull <- JR.aget(JR.get(list, "objectArray"), index)
            if (!is.null(layerInterfaceCanBeNull)) {
                layerInterface <- layerInterfaceCanBeNull
                JR.send(allBinaryLayerManager, "jm_remove_1", layerInterface)
                destroyedEvent <- JR.send(destroyEventCircularStaticPool, "jm_getInstanceForLayer_1", layerInterface)
                JR.send(destroyedEventHandler, "jm_fireEvent_1", destroyedEvent)
            } else {
                commonStrings <- CommonStrings.jm_getInstance_0()
            }
                index <- JR.i32(index + 1)
            }
        }
        JR.send(list, "jm_clear_0")
}
JR.defineMethod(DestroyedLayerProcessor.jclass, "jm_process_1", DestroyedLayerProcessor.jvm_process_1)



