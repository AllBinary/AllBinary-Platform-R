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
# package org.allbinary.game.input

GameInputProcessor.jclass <- JR.newClass("GameInputProcessor", function() JObject.jclass, function() list(),
    list(), FALSE)
GameInputProcessor.jcell_instance <- NULL
GameInputProcessor.jclinitDone <- FALSE
GameInputProcessor.jclinit <- function() {
    if (!GameInputProcessor.jclinitDone) {
        GameInputProcessor.jclinitDone <<- TRUE
        GameInputProcessor.jcell_instance <<- GameInputProcessor.jnew_0()
    }
    invisible(NULL)
}
GameInputProcessor.jstatic_instance <- function() { GameInputProcessor.jclinit(); GameInputProcessor.jcell_instance }
GameInputProcessor.jsetstatic_instance <- function(jvalue) { GameInputProcessor.jclinit(); GameInputProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

GameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

GameInputProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameInputProcessor.jfields(this)
    invisible(this)
}
GameInputProcessor.jnew_0 <- function() { this <- JR.newObject(GameInputProcessor.jclass); GameInputProcessor.jinit_0(this); this }

GameInputProcessor.jm_getInstance_0 <- function() {
        return(GameInputProcessor.jstatic_instance())
}

GameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
}
JR.defineMethod(GameInputProcessor.jclass, "jm_processEvent_2", GameInputProcessor.jvm_processEvent_2)

GameInputProcessor.jvm_processReleasedEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
}
JR.defineMethod(GameInputProcessor.jclass, "jm_processReleasedEvent_2", GameInputProcessor.jvm_processReleasedEvent_2)

GameInputProcessor.jvm_processAnalog_3 <- function(this, allbinaryLayerManager, gameKeyEvent, analogValue) {
}
JR.defineMethod(GameInputProcessor.jclass, "jm_processAnalog_3", GameInputProcessor.jvm_processAnalog_3)

GameInputProcessor.jvm_process_2 <- function(this, allbinaryLayerManager, keyAsInteger) {
}
JR.defineMethod(GameInputProcessor.jclass, "jm_process_2", GameInputProcessor.jvm_process_2)

GameInputProcessor.jvm_processReleased_2 <- function(this, allbinaryLayerManager, keyAsInteger) {
}
JR.defineMethod(GameInputProcessor.jclass, "jm_processReleased_2", GameInputProcessor.jvm_processReleased_2)



