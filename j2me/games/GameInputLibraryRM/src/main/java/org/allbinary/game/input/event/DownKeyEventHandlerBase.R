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

DownKeyEventHandlerBase.jclass <- JR.newClass("DownKeyEventHandlerBase", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL), FALSE)
DownKeyEventHandlerBase.jcell_TOTAL_LISTENERS <- NULL
DownKeyEventHandlerBase.jcell_LISTENER_LABEL <- NULL
DownKeyEventHandlerBase.jclinitDone <- FALSE
DownKeyEventHandlerBase.jclinit <- function() {
    if (!DownKeyEventHandlerBase.jclinitDone) {
        DownKeyEventHandlerBase.jclinitDone <<- TRUE
        DownKeyEventHandlerBase.jcell_TOTAL_LISTENERS <<- " Total PlayerGameInput Listeners: "
        DownKeyEventHandlerBase.jcell_LISTENER_LABEL <<- " PlayerGameInput Listener: "
    }
    invisible(NULL)
}
DownKeyEventHandlerBase.jstatic_TOTAL_LISTENERS <- function() { DownKeyEventHandlerBase.jclinit(); DownKeyEventHandlerBase.jcell_TOTAL_LISTENERS }
DownKeyEventHandlerBase.jsetstatic_TOTAL_LISTENERS <- function(jvalue) { DownKeyEventHandlerBase.jclinit(); DownKeyEventHandlerBase.jcell_TOTAL_LISTENERS <<- jvalue; invisible(jvalue) }
DownKeyEventHandlerBase.jstatic_LISTENER_LABEL <- function() { DownKeyEventHandlerBase.jclinit(); DownKeyEventHandlerBase.jcell_LISTENER_LABEL }
DownKeyEventHandlerBase.jsetstatic_LISTENER_LABEL <- function(jvalue) { DownKeyEventHandlerBase.jclinit(); DownKeyEventHandlerBase.jcell_LISTENER_LABEL <<- jvalue; invisible(jvalue) }

DownKeyEventHandlerBase.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

DownKeyEventHandlerBase.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    DownKeyEventHandlerBase.jfields(this)
    invisible(this)
}
DownKeyEventHandlerBase.jnew_0 <- function() { this <- JR.newObject(DownKeyEventHandlerBase.jclass); DownKeyEventHandlerBase.jinit_0(this); this }

DownKeyEventHandlerBase.jvm_addListener_1 <- function(this, playerGameInput) {
        if (!JR.send(this$list, "jm_contains_1", playerGameInput)) {
            JR.send(this$list, "jm_add_1", playerGameInput)
        }
}
JR.defineMethod(DownKeyEventHandlerBase.jclass, "jm_addListener_1", DownKeyEventHandlerBase.jvm_addListener_1)

DownKeyEventHandlerBase.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(DownKeyEventHandlerBase.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(DownKeyEventHandlerBase.jclass, "jm_removeAllListeners_0", DownKeyEventHandlerBase.jvm_removeAllListeners_0)

DownKeyEventHandlerBase.jvm_removeListenerSingleThreaded_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(DownKeyEventHandlerBase.jclass, this, "jm_removeListenerSingleThreaded_1", eventListenerInterface)
}
JR.defineMethod(DownKeyEventHandlerBase.jclass, "jm_removeListenerSingleThreaded_1", DownKeyEventHandlerBase.jvm_removeListenerSingleThreaded_1)

DownKeyEventHandlerBase.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(DownKeyEventHandlerBase.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(DownKeyEventHandlerBase.jclass, "jm_removeListener_1", DownKeyEventHandlerBase.jvm_removeListener_1)

DownKeyEventHandlerBase.jvm_fireEventI_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                playerGameInput <- JR.aget(JR.get(this$list, "objectArray"), index)
                JR.send(playerGameInput, "jm_onDownKey_1", eventObject)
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
        index <- 0
        eventListenerInterface <- NULL
        while (index < JR.send(this$eventListenerInterfaceList, "jm_size_0")) {
            jcaught1 <- tryCatch({
                eventListenerInterface <- JR.send(this$eventListenerInterfaceList, "jm_get_1", index)
                JR.send(this, "jm_processI_2", eventObject, eventListenerInterface)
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
JR.defineMethod(DownKeyEventHandlerBase.jclass, "jm_fireEventI_1", DownKeyEventHandlerBase.jvm_fireEventI_1)

DownKeyEventHandlerBase.jvm_fireEventForGameKeyEvent_1 <- function(this, eventObject) {
        size <- JR.send(this$list, "jm_size_0")
        {
            index <- size
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                playerGameInput <- JR.aget(JR.get(this$list, "objectArray"), index)
                JR.send(playerGameInput, "jm_onDownKeyEvent_1", eventObject)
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
        index <- 0
        eventListenerInterface <- NULL
        while (index < JR.send(this$eventListenerInterfaceList, "jm_size_0")) {
            jcaught1 <- tryCatch({
                eventListenerInterface <- JR.send(this$eventListenerInterfaceList, "jm_get_1", index)
                JR.send(this, "jm_processEvent_2", eventObject, eventListenerInterface)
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
JR.defineMethod(DownKeyEventHandlerBase.jclass, "jm_fireEventForGameKeyEvent_1", DownKeyEventHandlerBase.jvm_fireEventForGameKeyEvent_1)

DownKeyEventHandlerBase.jvm_processI_2 <- function(this, eventObject, eventListenerInterface) {
        downKeyEventListenerInterface <- eventListenerInterface
        JR.send(downKeyEventListenerInterface, "jm_onDownKey_1", eventObject)
}
JR.defineMethod(DownKeyEventHandlerBase.jclass, "jm_processI_2", DownKeyEventHandlerBase.jvm_processI_2)

DownKeyEventHandlerBase.jvm_processEvent_2 <- function(this, eventObject, eventListenerInterface) {
        downKeyEventListenerInterface <- eventListenerInterface
        JR.send(downKeyEventListenerInterface, "jm_onDownKeyEvent_1", eventObject)
}
JR.defineMethod(DownKeyEventHandlerBase.jclass, "jm_processEvent_2", DownKeyEventHandlerBase.jvm_processEvent_2)

DownKeyEventHandlerBase.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(DownKeyEventHandlerBase.jclass, this, "jm_toString_0"))
        JR.send(stringBuffer, "jm_append_1", DownKeyEventHandlerBase.jstatic_TOTAL_LISTENERS())
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this$list, "jm_size_0"))
        eventListenerInterface <- NULL
        {
            index <- 0
            while (index < JR.send(this$list, "jm_size_0")) {
            jcaught1 <- tryCatch({
                eventListenerInterface <- JR.send(this$list, "jm_get_1", index)
                JR.send(stringBuffer, "jm_append_1", DownKeyEventHandlerBase.jstatic_LISTENER_LABEL())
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
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(DownKeyEventHandlerBase.jclass, "jm_toString_0", DownKeyEventHandlerBase.jvm_toString_0)



