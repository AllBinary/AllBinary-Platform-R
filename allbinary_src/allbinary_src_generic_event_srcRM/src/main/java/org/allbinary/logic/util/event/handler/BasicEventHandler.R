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
# package org.allbinary.logic.util.event.handler

BasicEventHandler.jclass <- JR.newClass("BasicEventHandler", function() JObject.jclass, function() list(BasicEventHandlerInterface.jclass),
    list(logUtil = NULL, eventListenerInterfaceList = NULL), FALSE)
BasicEventHandler.jcell_PERFORMANCE_MESSAGE <- NULL
BasicEventHandler.jclinitDone <- FALSE
BasicEventHandler.jclinit <- function() {
    if (!BasicEventHandler.jclinitDone) {
        BasicEventHandler.jclinitDone <<- TRUE
        BasicEventHandler.jcell_PERFORMANCE_MESSAGE <<- "Use Custom onEvent Methods for needed optimization"
    }
    invisible(NULL)
}
BasicEventHandler.jstatic_PERFORMANCE_MESSAGE <- function() { BasicEventHandler.jclinit(); BasicEventHandler.jcell_PERFORMANCE_MESSAGE }
BasicEventHandler.jsetstatic_PERFORMANCE_MESSAGE <- function(jvalue) { BasicEventHandler.jclinit(); BasicEventHandler.jcell_PERFORMANCE_MESSAGE <<- jvalue; invisible(jvalue) }

BasicEventHandler.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

BasicEventHandler.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicEventHandler.jfields(this)
        this$eventListenerInterfaceList <- BasicArrayListD.jnew_0()
    invisible(this)
}
BasicEventHandler.jnew_0 <- function() { this <- JR.newObject(BasicEventHandler.jclass); BasicEventHandler.jinit_0(this); this }

BasicEventHandler.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        LISTENER <- " Listener: "
        JR.send(stringBuffer, "jm_append_1", "Total Listeners: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this$eventListenerInterfaceList, "jm_size_0"))
        eventListenerInterface <- NULL
        index <- 0
        while (index < JR.send(this$eventListenerInterfaceList, "jm_size_0")) {
            jcaught1 <- tryCatch({
                eventListenerInterface <- JR.aget(JR.get(this$eventListenerInterfaceList, "objectArray"), index)
                JR.send(stringBuffer, "jm_append_1", LISTENER)
                JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", eventListenerInterface))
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
JR.defineMethod(BasicEventHandler.jclass, "jm_toString_0", BasicEventHandler.jvm_toString_0)

BasicEventHandler.jvm_removeAllListeners_0 <- function(this) {
        this$eventListenerInterfaceList <- BasicArrayListD.jnew_0()
}
JR.defineMethod(BasicEventHandler.jclass, "jm_removeAllListeners_0", BasicEventHandler.jvm_removeAllListeners_0)

BasicEventHandler.jvm_addListenerSingleThreaded_1 <- function(this, eventListenerInterface) {
        if (!JR.send(this$eventListenerInterfaceList, "jm_contains_1", eventListenerInterface)) {
            JR.send(this$eventListenerInterfaceList, "jm_add_1", eventListenerInterface)
        }
}
JR.defineMethod(BasicEventHandler.jclass, "jm_addListenerSingleThreaded_1", BasicEventHandler.jvm_addListenerSingleThreaded_1)

BasicEventHandler.jvm_addListenerInterface_1 <- function(this, eventListenerInterface) {
        if (!JR.send(this$eventListenerInterfaceList, "jm_contains_1", eventListenerInterface)) {
            JR.send(this$eventListenerInterfaceList, "jm_add_1", eventListenerInterface)
        }
}
JR.defineMethod(BasicEventHandler.jclass, "jm_addListenerInterface_1", BasicEventHandler.jvm_addListenerInterface_1)

BasicEventHandler.jvm_removeListenerSingleThreaded_1 <- function(this, eventListenerInterface) {
        JR.send(this$eventListenerInterfaceList, "jm_remove_1", eventListenerInterface)
}
JR.defineMethod(BasicEventHandler.jclass, "jm_removeListenerSingleThreaded_1", BasicEventHandler.jvm_removeListenerSingleThreaded_1)

BasicEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$eventListenerInterfaceList, "jm_remove_1", eventListenerInterface)
}
JR.defineMethod(BasicEventHandler.jclass, "jm_removeListener_1", BasicEventHandler.jvm_removeListener_1)

BasicEventHandler.jvm_fireEvent_1 <- function(this, eventObject) {
        index <- 0
        eventListenerInterface <- NULL
        while (index < JR.send(this$eventListenerInterfaceList, "jm_size_0")) {
            jcaught1 <- tryCatch({
                eventListenerInterface <- JR.aget(JR.get(this$eventListenerInterfaceList, "objectArray"), index)
                JR.send(this, "jm_process_2", eventObject, eventListenerInterface)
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
JR.defineMethod(BasicEventHandler.jclass, "jm_fireEvent_1", BasicEventHandler.jvm_fireEvent_1)

BasicEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        JR.send(eventListenerInterface, "jm_onEvent_1", eventObject)
}
JR.defineMethod(BasicEventHandler.jclass, "jm_process_2", BasicEventHandler.jvm_process_2)

BasicEventHandler.jvm_getEventListenerInterfaceListP_0 <- function(this) {
        return(this$eventListenerInterfaceList)
}
JR.defineMethod(BasicEventHandler.jclass, "jm_getEventListenerInterfaceListP_0", BasicEventHandler.jvm_getEventListenerInterfaceListP_0)



