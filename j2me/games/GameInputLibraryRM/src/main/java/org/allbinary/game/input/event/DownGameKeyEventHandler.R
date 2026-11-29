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

DownGameKeyEventHandler.jclass <- JR.newClass("DownGameKeyEventHandler", function() DownGameKeyEventHandlerBase.jclass, function() list(),
    list(playerInputIdFactory = NULL), FALSE)
DownGameKeyEventHandler.jcell_instance <- NULL
DownGameKeyEventHandler.jcell_instanceArray <- NULL
DownGameKeyEventHandler.jclinitDone <- FALSE
DownGameKeyEventHandler.jclinit <- function() {
    if (!DownGameKeyEventHandler.jclinitDone) {
        DownGameKeyEventHandler.jclinitDone <<- TRUE
        DownGameKeyEventHandler.jcell_instance <<- DownGameKeyEventHandler.jnew_0()
        DownGameKeyEventHandler.jcell_instanceArray <<- JR.arrayOf(list(), DownGameKeyEventHandlerBase.jnew_0(), DownGameKeyEventHandlerBase.jnew_0(), DownGameKeyEventHandlerBase.jnew_0(), DownGameKeyEventHandlerBase.jnew_0(), DownGameKeyEventHandlerBase.jnew_0(), DownGameKeyEventHandlerBase.jnew_0())
    }
    invisible(NULL)
}
DownGameKeyEventHandler.jstatic_instance <- function() { DownGameKeyEventHandler.jclinit(); DownGameKeyEventHandler.jcell_instance }
DownGameKeyEventHandler.jsetstatic_instance <- function(jvalue) { DownGameKeyEventHandler.jclinit(); DownGameKeyEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }
DownGameKeyEventHandler.jstatic_instanceArray <- function() { DownGameKeyEventHandler.jclinit(); DownGameKeyEventHandler.jcell_instanceArray }
DownGameKeyEventHandler.jsetstatic_instanceArray <- function(jvalue) { DownGameKeyEventHandler.jclinit(); DownGameKeyEventHandler.jcell_instanceArray <<- jvalue; invisible(jvalue) }

DownGameKeyEventHandler.jfields <- function(this) {
    this$playerInputIdFactory <- LocalPlayerInputIdFactory.jm_getInstance_0()
    invisible(NULL)
}

DownGameKeyEventHandler.jinit_0 <- function(this) {
    DownGameKeyEventHandlerBase.jinit_0(this)
    DownGameKeyEventHandler.jfields(this)
    invisible(this)
}
DownGameKeyEventHandler.jnew_0 <- function() { this <- JR.newObject(DownGameKeyEventHandler.jclass); DownGameKeyEventHandler.jinit_0(this); this }

DownGameKeyEventHandler.jm_getInstance_0 <- function() {
        return(DownGameKeyEventHandler.jstatic_instance())
}

DownGameKeyEventHandler.jvm_getInstanceForDevice_1 <- function(this, deviceId) {
        playerInputId <- JR.send(this$playerInputIdFactory, "jm_getPlayerForDevice_1", deviceId)
        return(JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), playerInputId))
}
JR.defineMethod(DownGameKeyEventHandler.jclass, "jm_getInstanceForDevice_1", DownGameKeyEventHandler.jvm_getInstanceForDevice_1)

DownGameKeyEventHandler.jvm_getInstanceForPlayer_1 <- function(this, playerInputId) {
        return(JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), playerInputId))
}
JR.defineMethod(DownGameKeyEventHandler.jclass, "jm_getInstanceForPlayer_1", DownGameKeyEventHandler.jvm_getInstanceForPlayer_1)

DownGameKeyEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.sendSuper(DownGameKeyEventHandler.jclass, this, "jm_removeAllListeners_0")
        {
            index <- JR.i32(JR.alength(DownGameKeyEventHandler.jstatic_instanceArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), index), "jm_removeAllListeners_0")
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(DownGameKeyEventHandler.jclass, "jm_removeAllListeners_0", DownGameKeyEventHandler.jvm_removeAllListeners_0)

DownGameKeyEventHandler.jvm_removeListenerSingleThreaded_1 <- function(this, eventListenerInterface) {
        JR.sendSuper(DownGameKeyEventHandler.jclass, this, "jm_removeListenerSingleThreaded_1", eventListenerInterface)
        {
            index <- JR.i32(JR.alength(DownGameKeyEventHandler.jstatic_instanceArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), index), "jm_removeListenerSingleThreaded_1", eventListenerInterface)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(DownGameKeyEventHandler.jclass, "jm_removeListenerSingleThreaded_1", DownGameKeyEventHandler.jvm_removeListenerSingleThreaded_1)

DownGameKeyEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.sendSuper(DownGameKeyEventHandler.jclass, this, "jm_removeListener_1", eventListenerInterface)
        {
            index <- JR.i32(JR.alength(DownGameKeyEventHandler.jstatic_instanceArray()) - 1)
            while (index >= 0) {
            JR.send(JR.aget(DownGameKeyEventHandler.jstatic_instanceArray(), index), "jm_removeListener_1", eventListenerInterface)
                index <- JR.i32(index - 1)
            }
        }
}
JR.defineMethod(DownGameKeyEventHandler.jclass, "jm_removeListener_1", DownGameKeyEventHandler.jvm_removeListener_1)



