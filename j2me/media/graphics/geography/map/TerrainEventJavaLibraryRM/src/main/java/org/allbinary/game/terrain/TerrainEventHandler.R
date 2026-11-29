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
# package org.allbinary.game.terrain

TerrainEventHandler.jclass <- JR.newClass("TerrainEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL), FALSE)
TerrainEventHandler.jcell_hashtable <- NULL
TerrainEventHandler.jclinitDone <- FALSE
TerrainEventHandler.jclinit <- function() {
    if (!TerrainEventHandler.jclinitDone) {
        TerrainEventHandler.jclinitDone <<- TRUE
        TerrainEventHandler.jcell_hashtable <<- JR.get(StdUtil.jm_getInstance_0(), "NULL_TABLE")
    }
    invisible(NULL)
}
TerrainEventHandler.jstatic_hashtable <- function() { TerrainEventHandler.jclinit(); TerrainEventHandler.jcell_hashtable }
TerrainEventHandler.jsetstatic_hashtable <- function(jvalue) { TerrainEventHandler.jclinit(); TerrainEventHandler.jcell_hashtable <<- jvalue; invisible(jvalue) }

TerrainEventHandler.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

TerrainEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    TerrainEventHandler.jfields(this)
    invisible(this)
}
TerrainEventHandler.jnew_0 <- function() { this <- JR.newObject(TerrainEventHandler.jclass); TerrainEventHandler.jinit_0(this); this }

TerrainEventHandler.jm_init_0 <- function() {
        TerrainEventHandler.jsetstatic_hashtable(JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0"))
}

TerrainEventHandler.jm_getInstance_1 <- function(anyType) {
        eventHandlerCanBeNull <- JR.send(TerrainEventHandler.jstatic_hashtable(), "jm_get_1", anyType)
        if (is.null(eventHandlerCanBeNull)) {
            eventHandlerCanBeNull <- TerrainEventHandler.jnew_0()
            JR.send(TerrainEventHandler.jstatic_hashtable(), "jm_put_2", anyType, eventHandlerCanBeNull)
        }
        return(eventHandlerCanBeNull)
}

TerrainEventHandler.jvm_addListener_1 <- function(this, terrainEventListener) {
        if (!JR.send(this$list, "jm_contains_1", terrainEventListener)) {
            JR.send(this$list, "jm_add_1", terrainEventListener)
        }
}
JR.defineMethod(TerrainEventHandler.jclass, "jm_addListener_1", TerrainEventHandler.jvm_addListener_1)

TerrainEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(TerrainEventHandler.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(TerrainEventHandler.jclass, "jm_removeAllListeners_0", TerrainEventHandler.jvm_removeAllListeners_0)

TerrainEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(TerrainEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(TerrainEventHandler.jclass, "jm_removeListener_1", TerrainEventHandler.jvm_removeListener_1)

TerrainEventHandler.jvm_fireEvent_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                terrainEventListener <- JR.send(this$list, "jm_get_1", index)
                JR.send(terrainEventListener, "jm_onTerrainEvent_1", eventObject)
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
        JR.sendSuper(TerrainEventHandler.jclass, this, "jm_fireEvent_1", eventObject)
}
JR.defineMethod(TerrainEventHandler.jclass, "jm_fireEvent_1", TerrainEventHandler.jvm_fireEvent_1)

TerrainEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        terrainEventListenerInterface <- eventListenerInterface
        JR.send(terrainEventListenerInterface, "jm_onTerrainEvent_1", eventObject)
}
JR.defineMethod(TerrainEventHandler.jclass, "jm_process_2", TerrainEventHandler.jvm_process_2)



