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
# package org.allbinary.game.midlet

GameMidletEventHandler.jclass <- JR.newClass("GameMidletEventHandler", function() BasicEventHandler.jclass, function() list(),
    list(), FALSE)
GameMidletEventHandler.jcell_gameKeyEventHandler <- NULL
GameMidletEventHandler.jclinitDone <- FALSE
GameMidletEventHandler.jclinit <- function() {
    if (!GameMidletEventHandler.jclinitDone) {
        GameMidletEventHandler.jclinitDone <<- TRUE
        GameMidletEventHandler.jcell_gameKeyEventHandler <<- GameMidletEventHandler.jnew_0()
    }
    invisible(NULL)
}
GameMidletEventHandler.jstatic_gameKeyEventHandler <- function() { GameMidletEventHandler.jclinit(); GameMidletEventHandler.jcell_gameKeyEventHandler }
GameMidletEventHandler.jsetstatic_gameKeyEventHandler <- function(jvalue) { GameMidletEventHandler.jclinit(); GameMidletEventHandler.jcell_gameKeyEventHandler <<- jvalue; invisible(jvalue) }

GameMidletEventHandler.jfields <- function(this) {
    invisible(NULL)
}

GameMidletEventHandler.jinit_0 <- function(this) {
    BasicEventHandler.jinit_0(this)
    GameMidletEventHandler.jfields(this)
    invisible(this)
}
GameMidletEventHandler.jnew_0 <- function() { this <- JR.newObject(GameMidletEventHandler.jclass); GameMidletEventHandler.jinit_0(this); this }

GameMidletEventHandler.jm_getInstance_0 <- function() {
        return(GameMidletEventHandler.jstatic_gameKeyEventHandler())
}

GameMidletEventHandler.jvm_process_2 <- function(this, eventObject, eventListenerInterface) {
        gameMidletEventListener <- eventListenerInterface
        JR.send(gameMidletEventListener, "jm_onGameEnd_1", eventObject)
}
JR.defineMethod(GameMidletEventHandler.jclass, "jm_process_2", GameMidletEventHandler.jvm_process_2)



