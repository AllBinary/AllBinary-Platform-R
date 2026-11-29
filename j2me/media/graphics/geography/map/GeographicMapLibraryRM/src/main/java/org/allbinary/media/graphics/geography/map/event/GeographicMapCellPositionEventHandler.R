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
# package org.allbinary.media.graphics.geography.map.event

GeographicMapCellPositionEventHandler.jclass <- JR.newClass("GeographicMapCellPositionEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL), FALSE)
GeographicMapCellPositionEventHandler.jcell_instance <- NULL
GeographicMapCellPositionEventHandler.jclinitDone <- FALSE
GeographicMapCellPositionEventHandler.jclinit <- function() {
    if (!GeographicMapCellPositionEventHandler.jclinitDone) {
        GeographicMapCellPositionEventHandler.jclinitDone <<- TRUE
        GeographicMapCellPositionEventHandler.jcell_instance <<- GeographicMapCellPositionEventHandler.jnew_0()
    }
    invisible(NULL)
}
GeographicMapCellPositionEventHandler.jstatic_instance <- function() { GeographicMapCellPositionEventHandler.jclinit(); GeographicMapCellPositionEventHandler.jcell_instance }
GeographicMapCellPositionEventHandler.jsetstatic_instance <- function(jvalue) { GeographicMapCellPositionEventHandler.jclinit(); GeographicMapCellPositionEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }

GeographicMapCellPositionEventHandler.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

GeographicMapCellPositionEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    GeographicMapCellPositionEventHandler.jfields(this)
    invisible(this)
}
GeographicMapCellPositionEventHandler.jnew_0 <- function() { this <- JR.newObject(GeographicMapCellPositionEventHandler.jclass); GeographicMapCellPositionEventHandler.jinit_0(this); this }

GeographicMapCellPositionEventHandler.jm_getInstance_0 <- function() {
        return(GeographicMapCellPositionEventHandler.jstatic_instance())
}

GeographicMapCellPositionEventHandler.jvm_addListener_1 <- function(this, miniMapLayer) {
        if (!JR.send(this$list, "jm_contains_1", miniMapLayer)) {
            JR.send(this$list, "jm_add_1", miniMapLayer)
        }
}
JR.defineMethod(GeographicMapCellPositionEventHandler.jclass, "jm_addListener_1", GeographicMapCellPositionEventHandler.jvm_addListener_1)

GeographicMapCellPositionEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(GeographicMapCellPositionEventHandler.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(GeographicMapCellPositionEventHandler.jclass, "jm_removeAllListeners_0", GeographicMapCellPositionEventHandler.jvm_removeAllListeners_0)

GeographicMapCellPositionEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(GeographicMapCellPositionEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(GeographicMapCellPositionEventHandler.jclass, "jm_removeListener_1", GeographicMapCellPositionEventHandler.jvm_removeListener_1)

GeographicMapCellPositionEventHandler.jvm_fireEvent_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                miniMapLayer <- JR.send(this$list, "jm_get_1", index)
                JR.send(miniMapLayer, "jm_onGeographicMapCellPositionEvent_1", eventObject)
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
        JR.sendSuper(GeographicMapCellPositionEventHandler.jclass, this, "jm_fireEvent_1", eventObject)
}
JR.defineMethod(GeographicMapCellPositionEventHandler.jclass, "jm_fireEvent_1", GeographicMapCellPositionEventHandler.jvm_fireEvent_1)

GeographicMapCellPositionEventHandler.jvm_fireRemoveEvent_1 <- function(this, eventObject) {
        list <- this$eventListenerInterfaceList
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                miniMapLayer <- JR.send(this$list, "jm_get_1", index)
                JR.send(miniMapLayer, "jm_onRemoveGeographicMapCellPositionEvent_1", eventObject)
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
        eventListenerInterface <- NULL
        geographicMapCellPositionEventListenerInterface <- NULL
        size <- JR.send(list, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            jcaught1 <- tryCatch({
                eventListenerInterface <- JR.send(list, "jm_get_1", index)
                geographicMapCellPositionEventListenerInterface <- (eventListenerInterface)
                JR.send(geographicMapCellPositionEventListenerInterface, "jm_onRemoveGeographicMapCellPositionEvent_1", eventObject)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(EventStrings.jm_getInstance_0(), "FIRE_EVENT"), e)
                } else JR.throw(jcaught1)
            }
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(GeographicMapCellPositionEventHandler.jclass, "jm_fireRemoveEvent_1", GeographicMapCellPositionEventHandler.jvm_fireRemoveEvent_1)

GeographicMapCellPositionEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        geographicMapCellPositionEventListenerInterface <- (eventListenerInterface)
        JR.send(geographicMapCellPositionEventListenerInterface, "jm_onGeographicMapCellPositionEvent_1", eventObject)
}
JR.defineMethod(GeographicMapCellPositionEventHandler.jclass, "jm_process_2", GeographicMapCellPositionEventHandler.jvm_process_2)



