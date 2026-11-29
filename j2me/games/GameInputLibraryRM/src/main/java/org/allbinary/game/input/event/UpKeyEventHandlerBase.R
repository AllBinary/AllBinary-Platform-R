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

UpKeyEventHandlerBase.jclass <- JR.newClass("UpKeyEventHandlerBase", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL), FALSE)
UpKeyEventHandlerBase.jcell_TOTAL_LISTENERS <- NULL
UpKeyEventHandlerBase.jcell_LISTENER_LABEL <- NULL
UpKeyEventHandlerBase.jclinitDone <- FALSE
UpKeyEventHandlerBase.jclinit <- function() {
    if (!UpKeyEventHandlerBase.jclinitDone) {
        UpKeyEventHandlerBase.jclinitDone <<- TRUE
        UpKeyEventHandlerBase.jcell_TOTAL_LISTENERS <<- " Total PlayerGameInput Listeners: "
        UpKeyEventHandlerBase.jcell_LISTENER_LABEL <<- " PlayerGameInput Listener: "
    }
    invisible(NULL)
}
UpKeyEventHandlerBase.jstatic_TOTAL_LISTENERS <- function() { UpKeyEventHandlerBase.jclinit(); UpKeyEventHandlerBase.jcell_TOTAL_LISTENERS }
UpKeyEventHandlerBase.jsetstatic_TOTAL_LISTENERS <- function(jvalue) { UpKeyEventHandlerBase.jclinit(); UpKeyEventHandlerBase.jcell_TOTAL_LISTENERS <<- jvalue; invisible(jvalue) }
UpKeyEventHandlerBase.jstatic_LISTENER_LABEL <- function() { UpKeyEventHandlerBase.jclinit(); UpKeyEventHandlerBase.jcell_LISTENER_LABEL }
UpKeyEventHandlerBase.jsetstatic_LISTENER_LABEL <- function(jvalue) { UpKeyEventHandlerBase.jclinit(); UpKeyEventHandlerBase.jcell_LISTENER_LABEL <<- jvalue; invisible(jvalue) }

UpKeyEventHandlerBase.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

UpKeyEventHandlerBase.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    UpKeyEventHandlerBase.jfields(this)
    invisible(this)
}
UpKeyEventHandlerBase.jnew_0 <- function() { this <- JR.newObject(UpKeyEventHandlerBase.jclass); UpKeyEventHandlerBase.jinit_0(this); this }

UpKeyEventHandlerBase.jvm_addListener_1 <- function(this, playerGameInput) {
        if (!JR.send(this$list, "jm_contains_1", playerGameInput)) {
            JR.send(this$list, "jm_add_1", playerGameInput)
        }
}
JR.defineMethod(UpKeyEventHandlerBase.jclass, "jm_addListener_1", UpKeyEventHandlerBase.jvm_addListener_1)

UpKeyEventHandlerBase.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(UpKeyEventHandlerBase.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(UpKeyEventHandlerBase.jclass, "jm_removeAllListeners_0", UpKeyEventHandlerBase.jvm_removeAllListeners_0)

UpKeyEventHandlerBase.jvm_removeListenerSingleThreaded_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(UpKeyEventHandlerBase.jclass, this, "jm_removeListenerSingleThreaded_1", eventListenerInterface)
}
JR.defineMethod(UpKeyEventHandlerBase.jclass, "jm_removeListenerSingleThreaded_1", UpKeyEventHandlerBase.jvm_removeListenerSingleThreaded_1)

UpKeyEventHandlerBase.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(UpKeyEventHandlerBase.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(UpKeyEventHandlerBase.jclass, "jm_removeListener_1", UpKeyEventHandlerBase.jvm_removeListener_1)

UpKeyEventHandlerBase.jvm_fireEventForInteger_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                playerGameInput <- JR.aget(JR.get(this$list, "objectArray"), index)
                JR.send(playerGameInput, "jm_onUpKeyEvent_1", eventObject)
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
                JR.send(this, "jm_processForInteger_2", eventObject, eventListenerInterface)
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
JR.defineMethod(UpKeyEventHandlerBase.jclass, "jm_fireEventForInteger_1", UpKeyEventHandlerBase.jvm_fireEventForInteger_1)

UpKeyEventHandlerBase.jvm_processForInteger_2 <- function(this, eventObject, eventListenerInterface) {
        upKeyEventListenerInterface <- eventListenerInterface
        JR.send(upKeyEventListenerInterface, "jm_onUpKeyEvent_1", eventObject)
}
JR.defineMethod(UpKeyEventHandlerBase.jclass, "jm_processForInteger_2", UpKeyEventHandlerBase.jvm_processForInteger_2)

UpKeyEventHandlerBase.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(UpKeyEventHandlerBase.jclass, this, "jm_toString_0"))
        JR.send(stringBuffer, "jm_append_1", UpKeyEventHandlerBase.jstatic_TOTAL_LISTENERS())
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this$list, "jm_size_0"))
        {
            index <- 0
            while (index < JR.send(this$list, "jm_size_0")) {
            jcaught1 <- tryCatch({
                eventListenerInterface <- JR.send(this$list, "jm_get_1", index)
                JR.send(stringBuffer, "jm_append_1", UpKeyEventHandlerBase.jstatic_LISTENER_LABEL())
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
JR.defineMethod(UpKeyEventHandlerBase.jclass, "jm_toString_0", UpKeyEventHandlerBase.jvm_toString_0)



