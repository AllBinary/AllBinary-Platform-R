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

GameKeyEventHandler.jclass <- JR.newClass("GameKeyEventHandler", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, pressGameKeyEventHandler = NULL, upGameKeyEventHandler = NULL, downGameKeyEventHandler = NULL), FALSE)
GameKeyEventHandler.jcell_instance <- NULL
GameKeyEventHandler.jclinitDone <- FALSE
GameKeyEventHandler.jclinit <- function() {
    if (!GameKeyEventHandler.jclinitDone) {
        GameKeyEventHandler.jclinitDone <<- TRUE
        GameKeyEventHandler.jcell_instance <<- GameKeyEventHandler.jnew_0()
    }
    invisible(NULL)
}
GameKeyEventHandler.jstatic_instance <- function() { GameKeyEventHandler.jclinit(); GameKeyEventHandler.jcell_instance }
GameKeyEventHandler.jsetstatic_instance <- function(jvalue) { GameKeyEventHandler.jclinit(); GameKeyEventHandler.jcell_instance <<- jvalue; invisible(jvalue) }

GameKeyEventHandler.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    this$pressGameKeyEventHandler <- PressGameKeyEventHandler.jm_getInstance_0()
    this$upGameKeyEventHandler <- UpGameKeyEventHandler.jm_getInstance_0()
    this$downGameKeyEventHandler <- DownGameKeyEventHandler.jm_getInstance_0()
    invisible(NULL)
}
GameKeyEventHandler.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameKeyEventHandler.jfields(this)
    invisible(this)
}
GameKeyEventHandler.jnew_0 <- function() { this <- JR.newObject(GameKeyEventHandler.jclass); GameKeyEventHandler.jinit_0(this); this }

GameKeyEventHandler.jm_getInstance_0 <- function() {
        return(GameKeyEventHandler.jstatic_instance())
}

GameKeyEventHandler.jvm_removeAllListeners_0 <- function(this) {
        JR.send(this$pressGameKeyEventHandler, "jm_removeAllListeners_0")
        JR.send(this$upGameKeyEventHandler, "jm_removeAllListeners_0")
        JR.send(this$downGameKeyEventHandler, "jm_removeAllListeners_0")
}
JR.defineMethod(GameKeyEventHandler.jclass, "jm_removeAllListeners_0", GameKeyEventHandler.jvm_removeAllListeners_0)

GameKeyEventHandler.jvm_addListenerForPlayer_2 <- function(this, eventListenerInterface, playerInputId) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(eventListenerInterface), this, JR.get(this$commonStrings, "ADD_LISTENER"))
        JR.send(this$pressGameKeyEventHandler, "jm_addListenerSingleThreaded_1", eventListenerInterface)
        JR.send(JR.send(this$upGameKeyEventHandler, "jm_getInstanceForPlayer_1", playerInputId), "jm_addListenerSingleThreaded_1", eventListenerInterface)
        JR.send(JR.send(this$downGameKeyEventHandler, "jm_getInstanceForPlayer_1", playerInputId), "jm_addListenerSingleThreaded_1", eventListenerInterface)
}
JR.defineMethod(GameKeyEventHandler.jclass, "jm_addListenerForPlayer_2", GameKeyEventHandler.jvm_addListenerForPlayer_2)

GameKeyEventHandler.jvm_addListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(eventListenerInterface), this, JR.get(this$commonStrings, "ADD_LISTENER"))
        JR.send(this$pressGameKeyEventHandler, "jm_addListenerSingleThreaded_1", eventListenerInterface)
        JR.send(this$upGameKeyEventHandler, "jm_addListenerSingleThreaded_1", eventListenerInterface)
        JR.send(this$downGameKeyEventHandler, "jm_addListenerSingleThreaded_1", eventListenerInterface)
}
JR.defineMethod(GameKeyEventHandler.jclass, "jm_addListener_1", GameKeyEventHandler.jvm_addListener_1)

GameKeyEventHandler.jvm_removeListener_1 <- function(this, eventListenerInterface) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(eventListenerInterface), this, JR.get(this$commonStrings, "REMOVE_LISTENER"))
        JR.send(this$pressGameKeyEventHandler, "jm_removeListenerSingleThreaded_1", eventListenerInterface)
        JR.send(this$upGameKeyEventHandler, "jm_removeListenerSingleThreaded_1", eventListenerInterface)
        JR.send(this$downGameKeyEventHandler, "jm_removeListenerSingleThreaded_1", eventListenerInterface)
}
JR.defineMethod(GameKeyEventHandler.jclass, "jm_removeListener_1", GameKeyEventHandler.jvm_removeListener_1)



