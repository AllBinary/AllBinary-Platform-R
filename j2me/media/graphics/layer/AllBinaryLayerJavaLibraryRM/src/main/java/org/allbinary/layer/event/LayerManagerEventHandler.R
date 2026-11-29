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

LayerManagerEventHandler.jclass <- JR.newClass("LayerManagerEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL, CREATE = NULL, DELETE = NULL), FALSE)
LayerManagerEventHandler.jcell_instance <- NULL
LayerManagerEventHandler.jclinitDone <- FALSE
LayerManagerEventHandler.jclinit <- function() {
    if (!LayerManagerEventHandler.jclinitDone) {
        LayerManagerEventHandler.jclinitDone <<- TRUE
        LayerManagerEventHandler.jcell_instance <<- LayerManagerEventHandler.jnew_0()
    }
    invisible(NULL)
}
LayerManagerEventHandler.jstatic_instance <- function() { LayerManagerEventHandler.jclinit(); LayerManagerEventHandler.jcell_instance }
LayerManagerEventHandler.jsetstatic_instance <- function(jvalue) { LayerManagerEventHandler.jclinit(); LayerManagerEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }

LayerManagerEventHandler.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    this$CREATE <- "Create"
    this$DELETE <- "Delete"
    invisible(NULL)
}

LayerManagerEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    LayerManagerEventHandler.jfields(this)
    invisible(this)
}
LayerManagerEventHandler.jnew_0 <- function() { this <- JR.newObject(LayerManagerEventHandler.jclass); LayerManagerEventHandler.jinit_0(this); this }

LayerManagerEventHandler.jm_getInstance_0 <- function() {
        return(LayerManagerEventHandler.jstatic_instance())
}

LayerManagerEventHandler.jvm_addListener_1 <- function(this, layerManagerEventListener) {
        if (!JR.send(this$list, "jm_contains_1", layerManagerEventListener)) {
            JR.send(this$list, "jm_add_1", layerManagerEventListener)
        }
}
JR.defineMethod(LayerManagerEventHandler.jclass, "jm_addListener_1", LayerManagerEventHandler.jvm_addListener_1)

LayerManagerEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(LayerManagerEventHandler.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(LayerManagerEventHandler.jclass, "jm_removeAllListeners_0", LayerManagerEventHandler.jvm_removeAllListeners_0)

LayerManagerEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(LayerManagerEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(LayerManagerEventHandler.jclass, "jm_removeListener_1", LayerManagerEventHandler.jvm_removeListener_1)

LayerManagerEventHandler.jvm_fireEvent_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                layerManagerEventListener <- JR.aget(JR.get(this$list, "objectArray"), index)
                JR.send(layerManagerEventListener, "jm_onCreateLayerManagerEvent_1", eventObject)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(EventStrings.jm_getInstance_0(), "FIRE_EVENT"), e)
                } else JR.throw(jcaught1)
            }
            }
        }
        JR.sendSuper(LayerManagerEventHandler.jclass, this, "jm_fireEvent_1", eventObject)
}
JR.defineMethod(LayerManagerEventHandler.jclass, "jm_fireEvent_1", LayerManagerEventHandler.jvm_fireEvent_1)

LayerManagerEventHandler.jvm_fireDeleteEvent_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                layerManagerEventListener <- JR.aget(JR.get(this$list, "objectArray"), index)
                JR.send(layerManagerEventListener, "jm_onDeleteLayerManagerEvent_1", eventObject)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(EventStrings.jm_getInstance_0(), "FIRE_EVENT"), e)
                } else JR.throw(jcaught1)
            }
            }
        }
        eventListenerInterfaceList <- this$eventListenerInterfaceList
        eventListenerInterface <- NULL
        layerManagerEventListenerInterface <- NULL
        listenerIndex <- 0
        while (listenerIndex < JR.send(eventListenerInterfaceList, "jm_size_0")) {
            jcaught1 <- tryCatch({
                eventListenerInterface <- JR.aget(JR.get(eventListenerInterfaceList, "objectArray"), listenerIndex)
                layerManagerEventListenerInterface <- (eventListenerInterface)
                JR.send(layerManagerEventListenerInterface, "jm_onDeleteLayerManagerEvent_1", eventObject)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(EventStrings.jm_getInstance_0(), "FIRE_EVENT"), e)
                } else JR.throw(jcaught1)
            }
            listenerIndex <- JR.i32(listenerIndex + 1)
        }
}
JR.defineMethod(LayerManagerEventHandler.jclass, "jm_fireDeleteEvent_1", LayerManagerEventHandler.jvm_fireDeleteEvent_1)

LayerManagerEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        layerManagerEventListenerInterface <- (eventListenerInterface)
        JR.send(layerManagerEventListenerInterface, "jm_onCreateLayerManagerEvent_1", eventObject)
}
JR.defineMethod(LayerManagerEventHandler.jclass, "jm_process_2", LayerManagerEventHandler.jvm_process_2)



