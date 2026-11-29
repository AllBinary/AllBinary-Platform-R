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
# package org.allbinary.game.input.event

RawKeyEventHandler.jclass <- JR.newClass("RawKeyEventHandler", function() JObject.jclass, function() list(),
    list(logUtil = NULL, eventListenerInterfaceList = NULL), FALSE)
RawKeyEventHandler.jcell_instance <- NULL
RawKeyEventHandler.jcell_TOTAL_LISTENERS <- NULL
RawKeyEventHandler.jcell_LISTENER_LABEL <- NULL
RawKeyEventHandler.jclinitDone <- FALSE
RawKeyEventHandler.jclinit <- function() {
    if (!RawKeyEventHandler.jclinitDone) {
        RawKeyEventHandler.jclinitDone <<- TRUE
        RawKeyEventHandler.jcell_instance <<- RawKeyEventHandler.jnew_0()
        RawKeyEventHandler.jcell_TOTAL_LISTENERS <<- "Total Listeners: "
        RawKeyEventHandler.jcell_LISTENER_LABEL <<- " Listener: "
    }
    invisible(NULL)
}
RawKeyEventHandler.jstatic_instance <- function() { RawKeyEventHandler.jclinit(); RawKeyEventHandler.jcell_instance }
RawKeyEventHandler.jsetstatic_instance <- function(jvalue) { RawKeyEventHandler.jclinit(); RawKeyEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }
RawKeyEventHandler.jstatic_TOTAL_LISTENERS <- function() { RawKeyEventHandler.jclinit(); RawKeyEventHandler.jcell_TOTAL_LISTENERS }
RawKeyEventHandler.jsetstatic_TOTAL_LISTENERS <- function(jvalue) { RawKeyEventHandler.jclinit(); RawKeyEventHandler.jcell_TOTAL_LISTENERS <<- jvalue; invisible(jvalue) }
RawKeyEventHandler.jstatic_LISTENER_LABEL <- function() { RawKeyEventHandler.jclinit(); RawKeyEventHandler.jcell_LISTENER_LABEL }
RawKeyEventHandler.jsetstatic_LISTENER_LABEL <- function(jvalue) { RawKeyEventHandler.jclinit(); RawKeyEventHandler.jcell_LISTENER_LABEL <<- jvalue; invisible(jvalue) }

RawKeyEventHandler.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

RawKeyEventHandler.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    RawKeyEventHandler.jfields(this)
        this$eventListenerInterfaceList <- BasicArrayListD.jnew_0()
    invisible(this)
}
RawKeyEventHandler.jnew_0 <- function() { this <- JR.newObject(RawKeyEventHandler.jclass); RawKeyEventHandler.jinit_0(this); this }

RawKeyEventHandler.jm_getInstance_0 <- function() {
        return(RawKeyEventHandler.jstatic_instance())
}

RawKeyEventHandler.jvm_removeAllListeners_0 <- function(this) {
        this$eventListenerInterfaceList <- BasicArrayListD.jnew_0()
}
JR.defineMethod(RawKeyEventHandler.jclass, "jm_removeAllListeners_0", RawKeyEventHandler.jvm_removeAllListeners_0)

RawKeyEventHandler.jvm_addListeners_1 <- function(this, vector) {
        eventListenerInterface <- NULL
        size <- JR.send(vector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            eventListenerInterface <- JR.send(vector, "jm_get_1", index)
            JR.send(this, "jm_addListener_1", eventListenerInterface)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(RawKeyEventHandler.jclass, "jm_addListeners_1", RawKeyEventHandler.jvm_addListeners_1)

RawKeyEventHandler.jvm_addListenerSingleThreaded_1 <- function(this, eventListenerInterface) {
        if (!JR.send(this$eventListenerInterfaceList, "jm_contains_1", eventListenerInterface)) {
            JR.send(this$eventListenerInterfaceList, "jm_add_1", eventListenerInterface)
        }
}
JR.defineMethod(RawKeyEventHandler.jclass, "jm_addListenerSingleThreaded_1", RawKeyEventHandler.jvm_addListenerSingleThreaded_1)

RawKeyEventHandler.jvm_addListener_1 <- function(this, eventListenerInterface) {
        if (!JR.send(this$eventListenerInterfaceList, "jm_contains_1", eventListenerInterface)) {
            JR.send(this$eventListenerInterfaceList, "jm_add_1", eventListenerInterface)
        }
}
JR.defineMethod(RawKeyEventHandler.jclass, "jm_addListener_1", RawKeyEventHandler.jvm_addListener_1)

RawKeyEventHandler.jvm_removeListenerSingleThreaded_1 <- function(this, eventListenerInterface) {
        JR.send(this$eventListenerInterfaceList, "jm_remove_1", eventListenerInterface)
}
JR.defineMethod(RawKeyEventHandler.jclass, "jm_removeListenerSingleThreaded_1", RawKeyEventHandler.jvm_removeListenerSingleThreaded_1)

RawKeyEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$eventListenerInterfaceList, "jm_remove_1", eventListenerInterface)
}
JR.defineMethod(RawKeyEventHandler.jclass, "jm_removeListener_1", RawKeyEventHandler.jvm_removeListener_1)

RawKeyEventHandler.jvm_fireEvent_3 <- function(this, keyCode, deviceId, repeated) {
        eventListenerInterface <- NULL
        index <- 0
        while (index < JR.send(this$eventListenerInterfaceList, "jm_size_0")) {
            jcaught1 <- tryCatch({
                eventListenerInterface <- JR.send(this$eventListenerInterfaceList, "jm_get_1", index)
                JR.send(this, "jm_process_4", keyCode, deviceId, repeated, eventListenerInterface)
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(EventStrings.jm_getInstance_0(), "FIRE_EVENT"), e)
                } else JR.throw(jcaught1)
            }
            index <- JR.i32(index + 1)
        }
}
JR.defineMethod(RawKeyEventHandler.jclass, "jm_fireEvent_3", RawKeyEventHandler.jvm_fireEvent_3)

RawKeyEventHandler.jvm_process_4 <- function(this, keyCode, deviceId, repeated, eventListenerInterface) {
        JR.send(eventListenerInterface, "jm_onEventRaw_3", keyCode, deviceId, repeated)
}
JR.defineMethod(RawKeyEventHandler.jclass, "jm_process_4", RawKeyEventHandler.jvm_process_4)

RawKeyEventHandler.jvm_getEventListenerInterfaceListP_0 <- function(this) {
        return(this$eventListenerInterfaceList)
}
JR.defineMethod(RawKeyEventHandler.jclass, "jm_getEventListenerInterfaceListP_0", RawKeyEventHandler.jvm_getEventListenerInterfaceListP_0)

RawKeyEventHandler.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", RawKeyEventHandler.jstatic_TOTAL_LISTENERS())
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this$eventListenerInterfaceList, "jm_size_0"))
        eventListenerInterface <- NULL
        index <- 0
        while (index < JR.send(this$eventListenerInterfaceList, "jm_size_0")) {
            jcaught1 <- tryCatch({
                eventListenerInterface <- JR.send(this$eventListenerInterfaceList, "jm_get_1", index)
                JR.send(stringBuffer, "jm_append_1", RawKeyEventHandler.jstatic_LISTENER_LABEL())
                JR.send(stringBuffer, "jm_append_1", JR.toString(eventListenerInterface))
                NULL
            }, error = function(jerror) JR.caught(jerror))
            if (!is.null(jcaught1)) {
                if (JR.instanceOf(jcaught1, Exception.jclass)) {
                    e <- jcaught1
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "TOSTRING"), e)
                } else JR.throw(jcaught1)
            }
            index <- JR.i32(index + 1)
        }
        return(JR.toString(stringBuffer))
}
JR.defineMethod(RawKeyEventHandler.jclass, "jm_toString_0", RawKeyEventHandler.jvm_toString_0)



