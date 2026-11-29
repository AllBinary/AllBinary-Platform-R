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
# package org.allbinary.view.event

ViewPositionEventHandler.jclass <- JR.newClass("ViewPositionEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL), FALSE)
ViewPositionEventHandler.jcell_SINGLETON <- NULL
ViewPositionEventHandler.jclinitDone <- FALSE
ViewPositionEventHandler.jclinit <- function() {
    if (!ViewPositionEventHandler.jclinitDone) {
        ViewPositionEventHandler.jclinitDone <<- TRUE
        ViewPositionEventHandler.jcell_SINGLETON <<- ViewPositionEventHandler.jnew_0()
    }
    invisible(NULL)
}
ViewPositionEventHandler.jstatic_SINGLETON <- function() { ViewPositionEventHandler.jclinit(); ViewPositionEventHandler.jcell_SINGLETON }
ViewPositionEventHandler.jsetstatic_SINGLETON <- function(jvalue) { ViewPositionEventHandler.jclinit(); ViewPositionEventHandler.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

ViewPositionEventHandler.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

ViewPositionEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    ViewPositionEventHandler.jfields(this)
    invisible(this)
}
ViewPositionEventHandler.jnew_0 <- function() { this <- JR.newObject(ViewPositionEventHandler.jclass); ViewPositionEventHandler.jinit_0(this); this }

ViewPositionEventHandler.jm_getInstance_0 <- function() {
        return(ViewPositionEventHandler.jstatic_SINGLETON())
}

ViewPositionEventHandler.jvm_addListener_1 <- function(this, layerInterface) {
        if (!JR.send(this$list, "jm_contains_1", layerInterface)) {
            JR.send(this$list, "jm_add_1", layerInterface)
        }
}
JR.defineMethod(ViewPositionEventHandler.jclass, "jm_addListener_1", ViewPositionEventHandler.jvm_addListener_1)

ViewPositionEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(ViewPositionEventHandler.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(ViewPositionEventHandler.jclass, "jm_removeAllListeners_0", ViewPositionEventHandler.jvm_removeAllListeners_0)

ViewPositionEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(ViewPositionEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(ViewPositionEventHandler.jclass, "jm_removeListener_1", ViewPositionEventHandler.jvm_removeListener_1)

ViewPositionEventHandler.jvm_fireEvent_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                layerInterface <- JR.aget(JR.get(this$list, "objectArray"), index)
                JR.send(layerInterface, "jm_onChangeEvent_1", eventObject)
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
        JR.sendSuper(ViewPositionEventHandler.jclass, this, "jm_fireEvent_1", eventObject)
}
JR.defineMethod(ViewPositionEventHandler.jclass, "jm_fireEvent_1", ViewPositionEventHandler.jvm_fireEvent_1)

ViewPositionEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        viewPositionEventListenerInterface <- (eventListenerInterface)
        JR.send(viewPositionEventListenerInterface, "jm_onChangeEvent_1", eventObject)
}
JR.defineMethod(ViewPositionEventHandler.jclass, "jm_process_2", ViewPositionEventHandler.jvm_process_2)



