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

UpGameKeyEventHandlerBase.jclass <- JR.newClass("UpGameKeyEventHandlerBase", function() BasicEventHandler.jclass, function() list(),
    list(list = NULL), FALSE)
UpGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS <- NULL
UpGameKeyEventHandlerBase.jcell_LISTENER_LABEL <- NULL
UpGameKeyEventHandlerBase.jclinitDone <- FALSE
UpGameKeyEventHandlerBase.jclinit <- function() {
    if (!UpGameKeyEventHandlerBase.jclinitDone) {
        UpGameKeyEventHandlerBase.jclinitDone <<- TRUE
        UpGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS <<- " Total PlayerGameInput Listeners: "
        UpGameKeyEventHandlerBase.jcell_LISTENER_LABEL <<- " PlayerGameInput Listener: "
    }
    invisible(NULL)
}
UpGameKeyEventHandlerBase.jstatic_TOTAL_LISTENERS <- function() { UpGameKeyEventHandlerBase.jclinit(); UpGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS }
UpGameKeyEventHandlerBase.jsetstatic_TOTAL_LISTENERS <- function(jvalue) { UpGameKeyEventHandlerBase.jclinit(); UpGameKeyEventHandlerBase.jcell_TOTAL_LISTENERS <<- jvalue; invisible(jvalue) }
UpGameKeyEventHandlerBase.jstatic_LISTENER_LABEL <- function() { UpGameKeyEventHandlerBase.jclinit(); UpGameKeyEventHandlerBase.jcell_LISTENER_LABEL }
UpGameKeyEventHandlerBase.jsetstatic_LISTENER_LABEL <- function(jvalue) { UpGameKeyEventHandlerBase.jclinit(); UpGameKeyEventHandlerBase.jcell_LISTENER_LABEL <<- jvalue; invisible(jvalue) }

UpGameKeyEventHandlerBase.jfields <- function(this) {
    this$list <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

UpGameKeyEventHandlerBase.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    UpGameKeyEventHandlerBase.jfields(this)
    invisible(this)
}
UpGameKeyEventHandlerBase.jnew_0 <- function() { this <- JR.newObject(UpGameKeyEventHandlerBase.jclass); UpGameKeyEventHandlerBase.jinit_0(this); this }

UpGameKeyEventHandlerBase.jvm_addListener_1 <- function(this, playerGameInput) {
        if (!JR.send(this$list, "jm_contains_1", playerGameInput)) {
            JR.send(this$list, "jm_add_1", playerGameInput)
        }
}
JR.defineMethod(UpGameKeyEventHandlerBase.jclass, "jm_addListener_1", UpGameKeyEventHandlerBase.jvm_addListener_1)

UpGameKeyEventHandlerBase.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$list, "jm_clear_0")
        JR.sendSuper(UpGameKeyEventHandlerBase.jclass, this, "jm_removeAllListeners_0")
}
JR.defineMethod(UpGameKeyEventHandlerBase.jclass, "jm_removeAllListeners_0", UpGameKeyEventHandlerBase.jvm_removeAllListeners_0)

UpGameKeyEventHandlerBase.jvm_removeListenerSingleThreaded_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(UpGameKeyEventHandlerBase.jclass, this, "jm_removeListenerSingleThreaded_1", eventListenerInterface)
}
JR.defineMethod(UpGameKeyEventHandlerBase.jclass, "jm_removeListenerSingleThreaded_1", UpGameKeyEventHandlerBase.jvm_removeListenerSingleThreaded_1)

UpGameKeyEventHandlerBase.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$list, "jm_remove_1", eventListenerInterface)
        JR.sendSuper(UpGameKeyEventHandlerBase.jclass, this, "jm_removeListener_1", eventListenerInterface)
}
JR.defineMethod(UpGameKeyEventHandlerBase.jclass, "jm_removeListener_1", UpGameKeyEventHandlerBase.jvm_removeListener_1)

UpGameKeyEventHandlerBase.jvm_fireEvent_1 <- function(this, eventObject) {
        {
            index <- JR.send(this$list, "jm_size_0")
            while ({ jvalue <- JR.i32(index - 1); index <- jvalue; jvalue } >= 0) {
            jcaught1 <- tryCatch({
                playerGameInput <- JR.aget(JR.get(this$list, "objectArray"), index)
                JR.send(playerGameInput, "jm_onUpGameKeyEvent_1", eventObject)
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
        JR.sendSuper(UpGameKeyEventHandlerBase.jclass, this, "jm_fireEvent_1", eventObject)
}
JR.defineMethod(UpGameKeyEventHandlerBase.jclass, "jm_fireEvent_1", UpGameKeyEventHandlerBase.jvm_fireEvent_1)

UpGameKeyEventHandlerBase.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        upGameKeyEventListenerInterface <- eventListenerInterface
        JR.send(upGameKeyEventListenerInterface, "jm_onUpGameKeyEvent_1", eventObject)
}
JR.defineMethod(UpGameKeyEventHandlerBase.jclass, "jm_process_2", UpGameKeyEventHandlerBase.jvm_process_2)

UpGameKeyEventHandlerBase.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        size <- JR.send(this$list, "jm_size_0")
        JR.send(stringBuffer, "jm_append_1", JR.sendSuper(UpGameKeyEventHandlerBase.jclass, this, "jm_toString_0"))
        JR.send(stringBuffer, "jm_append_1", UpGameKeyEventHandlerBase.jstatic_TOTAL_LISTENERS())
        JR.send(stringBuffer, "jm_appendint_1", size)
        {
            index <- 0
            while (index < size) {
            jcaught1 <- tryCatch({
                eventListenerInterface <- JR.send(this$list, "jm_get_1", index)
                JR.send(stringBuffer, "jm_append_1", UpGameKeyEventHandlerBase.jstatic_LISTENER_LABEL())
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
JR.defineMethod(UpGameKeyEventHandlerBase.jclass, "jm_toString_0", UpGameKeyEventHandlerBase.jvm_toString_0)



