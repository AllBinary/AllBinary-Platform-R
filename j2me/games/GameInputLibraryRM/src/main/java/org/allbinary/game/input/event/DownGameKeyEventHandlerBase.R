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
# package org.allbinary.game.input.event

DownGameKeyEventHandlerBase.jclass <- JR.newClass("DownGameKeyEventHandlerBase", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL), FALSE)
DownGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS <- NULL
DownGameKeyEventHandlerBase.jcell_LISTENER_LABEL <- NULL
DownGameKeyEventHandlerBase.jclinitDone <- FALSE
DownGameKeyEventHandlerBase.jclinit <- function() {
    if (!DownGameKeyEventHandlerBase.jclinitDone) {
        DownGameKeyEventHandlerBase.jclinitDone <<- TRUE
        DownGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS <<- " Total PlayerGameInput Listeners: "
        DownGameKeyEventHandlerBase.jcell_LISTENER_LABEL <<- " PlayerGameInput Listener: "
    }
    invisible(NULL)
}
DownGameKeyEventHandlerBase.jstatic_TOTAL_LISTENERS <- function() { DownGameKeyEventHandlerBase.jclinit(); DownGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS }
DownGameKeyEventHandlerBase.jsetstatic_TOTAL_LISTENERS <- function(jvalue) { DownGameKeyEventHandlerBase.jclinit(); DownGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS <<- jvalue; invisible(jvalue) }
DownGameKeyEventHandlerBase.jstatic_LISTENER_LABEL <- function() { DownGameKeyEventHandlerBase.jclinit(); DownGameKeyEventHandlerBase.jcell_LISTENER_LABEL }
DownGameKeyEventHandlerBase.jsetstatic_LISTENER_LABEL <- function(jvalue) { DownGameKeyEventHandlerBase.jclinit(); DownGameKeyEventHandlerBase.jcell_LISTENER_LABEL <<- jvalue; invisible(jvalue) }

DownGameKeyEventHandlerBase.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

DownGameKeyEventHandlerBase.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    DownGameKeyEventHandlerBase.jfields(this)
    invisible(this)
}
DownGameKeyEventHandlerBase.jnew_0 <- function() { this <- JR.newObject(DownGameKeyEventHandlerBase.jclass); DownGameKeyEventHandlerBase.jinit_0(this); this }

DownGameKeyEventHandlerBase.jvm_addListener_1 <- function(this, playerGameInput) {
        if (!JR.send(this$list, "jm_contains_1", playerGameInput)) {
            JR.send(this$list, "jm_add_1", playerGameInput)
        }
}
JR.defineMethod(DownGameKeyEventHandlerBase.jclass, "jm_addListener_1", DownGameKeyEventHandlerBase.jvm_addListener_1)

DownGameKeyEventHandlerBase.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(DownGameKeyEventHandlerBase.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(DownGameKeyEventHandlerBase.jclass, "jm_removeAllListeners_0", DownGameKeyEventHandlerBase.jvm_removeAllListeners_0)

DownGameKeyEventHandlerBase.jvm_removeListenerSingleThreaded_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(DownGameKeyEventHandlerBase.jclass, this, "jm_removeListenerSingleThreaded_1", eventListenerInterface)
}
JR.defineMethod(DownGameKeyEventHandlerBase.jclass, "jm_removeListenerSingleThreaded_1", DownGameKeyEventHandlerBase.jvm_removeListenerSingleThreaded_1)

DownGameKeyEventHandlerBase.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(DownGameKeyEventHandlerBase.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(DownGameKeyEventHandlerBase.jclass, "jm_removeListener_1", DownGameKeyEventHandlerBase.jvm_removeListener_1)

DownGameKeyEventHandlerBase.jvm_fireEvent_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                playerGameInput <- JR.aget(JR.get(this$list, "objectArray"), index)
                JR.send(playerGameInput, "jm_onDownGameKeyEvent_1", eventObject)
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
        JR.sendSuper(DownGameKeyEventHandlerBase.jclass, this, "jm_fireEvent_1", eventObject)
}
JR.defineMethod(DownGameKeyEventHandlerBase.jclass, "jm_fireEvent_1", DownGameKeyEventHandlerBase.jvm_fireEvent_1)

DownGameKeyEventHandlerBase.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        downGameKeyEventListenerInterface <- eventListenerInterface
        JR.send(downGameKeyEventListenerInterface, "jm_onDownGameKeyEvent_1", eventObject)
}
JR.defineMethod(DownGameKeyEventHandlerBase.jclass, "jm_process_2", DownGameKeyEventHandlerBase.jvm_process_2)

DownGameKeyEventHandlerBase.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(DownGameKeyEventHandlerBase.jclass, this, "jm_toString_0"))
        JR.send(stringBuffer, "jm_append_1", DownGameKeyEventHandlerBase.jstatic_TOTAL_LISTENERS())
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this$list, "jm_size_0"))
        eventListenerInterface <- NULL
        size <- JR.send(this$list, "jm_size_0")
        index <- 0
        while (index < size) {
            jcaught1 <- tryCatch({
                eventListenerInterface <- JR.send(this$list, "jm_get_1", index)
                JR.send(stringBuffer, "jm_append_1", DownGameKeyEventHandlerBase.jstatic_LISTENER_LABEL())
                JR.send(stringBuffer, "jm_append_1", JR.toString(eventListenerInterface))
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, JR.get(this$commonStrings, "TOSTRING"), e)
                } else JR.throw(jcaught1)
            }
            index <- JR.i32(index + 1)
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(DownGameKeyEventHandlerBase.jclass, "jm_toString_0", DownGameKeyEventHandlerBase.jvm_toString_0)



