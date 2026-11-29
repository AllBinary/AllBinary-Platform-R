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

UpKeyEventHandler.jclass <- JR.newClass("UpKeyEventHandler", function() UpKeyEventHandlerBase.jclass, function() list(),
    list(playerInputIdFactory = NULL), FALSE)
UpKeyEventHandler.jcell_instance <- NULL
UpKeyEventHandler.jcell_instanceArray <- NULL
UpKeyEventHandler.jclinitDone <- FALSE
UpKeyEventHandler.jclinit <- function() {
    if (!UpKeyEventHandler.jclinitDone) {
        UpKeyEventHandler.jclinitDone <<- TRUE
        UpKeyEventHandler.jcell_instance <<- UpKeyEventHandler.jnew_0()
        UpKeyEventHandler.jcell_instanceArray <<- JR.arrayOf(list(), UpKeyEventHandlerBase.jnew_0(), UpKeyEventHandlerBase.jnew_0(), UpKeyEventHandlerBase.jnew_0(), UpKeyEventHandlerBase.jnew_0(), UpKeyEventHandlerBase.jnew_0(), UpKeyEventHandlerBase.jnew_0())
    }
    invisible(NULL)
}
UpKeyEventHandler.jstatic_instance <- function() { UpKeyEventHandler.jclinit(); UpKeyEventHandler.jcell_instance }
UpKeyEventHandler.jsetstatic_instance <- function(jvalue) { UpKeyEventHandler.jclinit(); UpKeyEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }
UpKeyEventHandler.jstatic_instanceArray <- function() { UpKeyEventHandler.jclinit(); UpKeyEventHandler.jcell_instanceArray }
UpKeyEventHandler.jsetstatic_instanceArray <- function(jvalue) { UpKeyEventHandler.jclinit(); UpKeyEventHandler.jcell_instanceArray <<- jvalue; invisible(jvalue) }

UpKeyEventHandler.jfields <- function(this) {
    this$playerInputIdFactory <- LocalPlayerInputIdFactory.jm_getInstance_0()
    invisible(NULL)
}

UpKeyEventHandler.jinit_0 <- function(this) {
    UpKeyEventHandlerBase.jinit_0(this)
    UpKeyEventHandler.jfields(this)
    invisible(this)
}
UpKeyEventHandler.jnew_0 <- function() { this <- JR.newObject(UpKeyEventHandler.jclass); UpKeyEventHandler.jinit_0(this); this }

UpKeyEventHandler.jm_getInstance_0 <- function() {
        return(UpKeyEventHandler.jstatic_instance())
}

UpKeyEventHandler.jvm_getInstanceForDevice_1 <- function(this, deviceId) {
        playerInputId <- JR.send(this$playerInputIdFactory, "jm_getPlayerForDevice_1", deviceId)
        return(JR.aget(UpKeyEventHandler.jstatic_instanceArray(), playerInputId))
}
JR.defineMethod(UpKeyEventHandler.jclass, "jm_getInstanceForDevice_1", UpKeyEventHandler.jvm_getInstanceForDevice_1)

UpKeyEventHandler.jvm_getInstanceForPlayer_1 <- function(this, playerInputId) {
        return(JR.aget(UpKeyEventHandler.jstatic_instanceArray(), playerInputId))
}
JR.defineMethod(UpKeyEventHandler.jclass, "jm_getInstanceForPlayer_1", UpKeyEventHandler.jvm_getInstanceForPlayer_1)

UpKeyEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.sendSuper(UpKeyEventHandler.jclass, this, "jm_removeAllListeners_0")
        {
            index <- JR.i32(JR.alength(UpKeyEventHandler.jstatic_instanceArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(UpKeyEventHandler.jstatic_instanceArray(), index), "jm_removeAllListeners_0")
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(UpKeyEventHandler.jclass, "jm_removeAllListeners_0", UpKeyEventHandler.jvm_removeAllListeners_0)

UpKeyEventHandler.jvm_removeListenerSingleThreaded_1 <- function(this, eventListenerInterface) {
        JR.sendSuper(UpKeyEventHandler.jclass, this, "jm_removeListenerSingleThreaded_1", eventListenerInterface)
        {
            index <- JR.i32(JR.alength(UpKeyEventHandler.jstatic_instanceArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(UpKeyEventHandler.jstatic_instanceArray(), index), "jm_removeListenerSingleThreaded_1", eventListenerInterface)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(UpKeyEventHandler.jclass, "jm_removeListenerSingleThreaded_1", UpKeyEventHandler.jvm_removeListenerSingleThreaded_1)

UpKeyEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.sendSuper(UpKeyEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
        {
            index <- JR.i32(JR.alength(UpKeyEventHandler.jstatic_instanceArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(UpKeyEventHandler.jstatic_instanceArray(), index), "jm_removeListener_1", eventListenerInterface)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(UpKeyEventHandler.jclass, "jm_removeListener_1", UpKeyEventHandler.jvm_removeListener_1)



