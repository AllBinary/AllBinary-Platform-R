# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.media.graphics.geography.map

GeographicMapEventHandler.jclass <- JR.newClass("GeographicMapEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL), FALSE)
GeographicMapEventHandler.jcell_instance <- NULL
GeographicMapEventHandler.jclinitDone <- FALSE
GeographicMapEventHandler.jclinit <- function() {
    if (!GeographicMapEventHandler.jclinitDone) {
        GeographicMapEventHandler.jclinitDone <<- TRUE
        GeographicMapEventHandler.jcell_instance <<- GeographicMapEventHandler.jnew_0()
    }
    invisible(NULL)
}
GeographicMapEventHandler.jstatic_instance <- function() { GeographicMapEventHandler.jclinit(); GeographicMapEventHandler.jcell_instance }
GeographicMapEventHandler.jsetstatic_instance <- function(jvalue) { GeographicMapEventHandler.jclinit(); GeographicMapEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }

GeographicMapEventHandler.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

GeographicMapEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    GeographicMapEventHandler.jfields(this)
    invisible(this)
}
GeographicMapEventHandler.jnew_0 <- function() { this <- JR.newObject(GeographicMapEventHandler.jclass); GeographicMapEventHandler.jinit_0(this); this }

GeographicMapEventHandler.jm_getInstance_0 <- function() {
        return(GeographicMapEventHandler.jstatic_instance())
}

GeographicMapEventHandler.jvm_addListener_1 <- function(this, gameLayer) {
        if (!JR.send(this$list, "jm_contains_1", gameLayer)) {
            JR.send(this$list, "jm_add_1", gameLayer)
        }
}
JR.defineMethod(GeographicMapEventHandler.jclass, "jm_addListener_1", GeographicMapEventHandler.jvm_addListener_1)

GeographicMapEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(GeographicMapEventHandler.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(GeographicMapEventHandler.jclass, "jm_removeAllListeners_0", GeographicMapEventHandler.jvm_removeAllListeners_0)

GeographicMapEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(GeographicMapEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(GeographicMapEventHandler.jclass, "jm_removeListener_1", GeographicMapEventHandler.jvm_removeListener_1)

GeographicMapEventHandler.jvm_fireEvent_0 <- function(this) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                gameLayer <- JR.send(this$list, "jm_get_1", index)
                JR.send(gameLayer, "jm_move_0")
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
}
JR.defineMethod(GeographicMapEventHandler.jclass, "jm_fireEvent_0", GeographicMapEventHandler.jvm_fireEvent_0)



