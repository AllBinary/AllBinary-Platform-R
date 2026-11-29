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

DownKeyEventHandler.jclass <- JR.newClass("DownKeyEventHandler", function() DownKeyEventHandlerBase.jclass, function() list(),
    list(playerInputIdFactory = NULL), FALSE)
DownKeyEventHandler.jcell_instance <- NULL
DownKeyEventHandler.jcell_instanceArray <- NULL
DownKeyEventHandler.jclinitDone <- FALSE
DownKeyEventHandler.jclinit <- function() {
    if (!DownKeyEventHandler.jclinitDone) {
        DownKeyEventHandler.jclinitDone <<- TRUE
        DownKeyEventHandler.jcell_instance <<- DownKeyEventHandler.jnew_0()
        DownKeyEventHandler.jcell_instanceArray <<- JR.arrayOf(list(), DownKeyEventHandlerBase.jnew_0(), DownKeyEventHandlerBase.jnew_0(), DownKeyEventHandlerBase.jnew_0(), DownKeyEventHandlerBase.jnew_0(), DownKeyEventHandlerBase.jnew_0(), DownKeyEventHandlerBase.jnew_0())
    }
    invisible(NULL)
}
DownKeyEventHandler.jstatic_instance <- function() { DownKeyEventHandler.jclinit(); DownKeyEventHandler.jcell_instance }
DownKeyEventHandler.jsetstatic_instance <- function(jvalue) { DownKeyEventHandler.jclinit(); DownKeyEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }
DownKeyEventHandler.jstatic_instanceArray <- function() { DownKeyEventHandler.jclinit(); DownKeyEventHandler.jcell_instanceArray }
DownKeyEventHandler.jsetstatic_instanceArray <- function(jvalue) { DownKeyEventHandler.jclinit(); DownKeyEventHandler.jcell_instanceArray <<- jvalue; invisible(jvalue) }

DownKeyEventHandler.jfields <- function(this) {
    this$playerInputIdFactory <- LocalPlayerInputIdFactory.jm_getInstance_0()
    invisible(NULL)
}

DownKeyEventHandler.jinit_0 <- function(this) {
    DownKeyEventHandlerBase.jinit_0(this)
    DownKeyEventHandler.jfields(this)
    invisible(this)
}
DownKeyEventHandler.jnew_0 <- function() { this <- JR.newObject(DownKeyEventHandler.jclass); DownKeyEventHandler.jinit_0(this); this }

DownKeyEventHandler.jm_getInstance_0 <- function() {
        return(DownKeyEventHandler.jstatic_instance())
}

DownKeyEventHandler.jvm_getInstanceForDevice_1 <- function(this, deviceId) {
        playerInputId <- JR.send(this$playerInputIdFactory, "jm_getPlayerForDevice_1", deviceId)
        return(JR.aget(DownKeyEventHandler.jstatic_instanceArray(), playerInputId))
}
JR.defineMethod(DownKeyEventHandler.jclass, "jm_getInstanceForDevice_1", DownKeyEventHandler.jvm_getInstanceForDevice_1)

DownKeyEventHandler.jvm_getInstanceForPlayer_1 <- function(this, playerInputId) {
        return(JR.aget(DownKeyEventHandler.jstatic_instanceArray(), playerInputId))
}
JR.defineMethod(DownKeyEventHandler.jclass, "jm_getInstanceForPlayer_1", DownKeyEventHandler.jvm_getInstanceForPlayer_1)

DownKeyEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.sendSuper(DownKeyEventHandler.jclass, this, "jm_removeAllListeners_0")
        {
            index <- JR.i32(JR.alength(DownKeyEventHandler.jstatic_instanceArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(DownKeyEventHandler.jstatic_instanceArray(), index), "jm_removeAllListeners_0")
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(DownKeyEventHandler.jclass, "jm_removeAllListeners_0", DownKeyEventHandler.jvm_removeAllListeners_0)

DownKeyEventHandler.jvm_removeListenerSingleThreaded_1 <- function(this, eventListenerInterface) {
        JR.sendSuper(DownKeyEventHandler.jclass, this, "jm_removeListenerSingleThreaded_1", eventListenerInterface)
        {
            index <- JR.i32(JR.alength(DownKeyEventHandler.jstatic_instanceArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(DownKeyEventHandler.jstatic_instanceArray(), index), "jm_removeListenerSingleThreaded_1", eventListenerInterface)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(DownKeyEventHandler.jclass, "jm_removeListenerSingleThreaded_1", DownKeyEventHandler.jvm_removeListenerSingleThreaded_1)

DownKeyEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.sendSuper(DownKeyEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
        {
            index <- JR.i32(JR.alength(DownKeyEventHandler.jstatic_instanceArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(DownKeyEventHandler.jstatic_instanceArray(), index), "jm_removeListener_1", eventListenerInterface)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(DownKeyEventHandler.jclass, "jm_removeListener_1", DownKeyEventHandler.jvm_removeListener_1)



