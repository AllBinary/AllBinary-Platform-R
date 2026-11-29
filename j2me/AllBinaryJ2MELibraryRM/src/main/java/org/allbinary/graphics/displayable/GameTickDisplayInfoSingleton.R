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
# package org.allbinary.graphics.displayable

GameTickDisplayInfoSingleton.jclass <- JR.newClass("GameTickDisplayInfoSingleton", function() JObject.jclass, function() list(),
    list(displayInfoSingleton = NULL, lastWidth = 0, lastHeight = 0, lastHalfWidth = 0, lastHalfHeight = 0), FALSE)
GameTickDisplayInfoSingleton.jcell_instance <- NULL
GameTickDisplayInfoSingleton.jclinitDone <- FALSE
GameTickDisplayInfoSingleton.jclinit <- function() {
    if (!GameTickDisplayInfoSingleton.jclinitDone) {
        GameTickDisplayInfoSingleton.jclinitDone <<- TRUE
        GameTickDisplayInfoSingleton.jcell_instance <<- GameTickDisplayInfoSingleton.jnew_0()
    }
    invisible(NULL)
}
GameTickDisplayInfoSingleton.jstatic_instance <- function() { GameTickDisplayInfoSingleton.jclinit(); GameTickDisplayInfoSingleton.jcell_instance }
GameTickDisplayInfoSingleton.jsetstatic_instance <- function(jvalue) { GameTickDisplayInfoSingleton.jclinit(); GameTickDisplayInfoSingleton.jcell_instance <<- jvalue; invisible(jvalue) }

GameTickDisplayInfoSingleton.jfields <- function(this) {
    this$displayInfoSingleton <- DisplayInfoSingleton.jm_getInstance_0()
    this$lastWidth <- JR.send(this$displayInfoSingleton, "jm_getLastWidth_0")
    this$lastHeight <- JR.send(this$displayInfoSingleton, "jm_getLastHeight_0")
    this$lastHalfWidth <- JR.send(this$displayInfoSingleton, "jm_getLastHalfWidth_0")
    this$lastHalfHeight <- JR.send(this$displayInfoSingleton, "jm_getLastHalfHeight_0")
    invisible(NULL)
}
GameTickDisplayInfoSingleton.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameTickDisplayInfoSingleton.jfields(this)
    invisible(this)
}
GameTickDisplayInfoSingleton.jnew_0 <- function() { this <- JR.newObject(GameTickDisplayInfoSingleton.jclass); GameTickDisplayInfoSingleton.jinit_0(this); this }

GameTickDisplayInfoSingleton.jm_getInstance_0 <- function() {
        return(GameTickDisplayInfoSingleton.jstatic_instance())
}

GameTickDisplayInfoSingleton.jvm_update_0 <- function(this) {
        this$lastWidth <- JR.send(this$displayInfoSingleton, "jm_getLastWidth_0")
        this$lastHeight <- JR.send(this$displayInfoSingleton, "jm_getLastHeight_0")
        this$lastHalfWidth <- JR.send(this$displayInfoSingleton, "jm_getLastHalfWidth_0")
        this$lastHalfHeight <- JR.send(this$displayInfoSingleton, "jm_getLastHalfHeight_0")
}
JR.defineMethod(GameTickDisplayInfoSingleton.jclass, "jm_update_0", GameTickDisplayInfoSingleton.jvm_update_0)

GameTickDisplayInfoSingleton.jvm_getLastWidth_0 <- function(this) {
        return(this$lastWidth)
}
JR.defineMethod(GameTickDisplayInfoSingleton.jclass, "jm_getLastWidth_0", GameTickDisplayInfoSingleton.jvm_getLastWidth_0)

GameTickDisplayInfoSingleton.jvm_getLastHeight_0 <- function(this) {
        return(this$lastHeight)
}
JR.defineMethod(GameTickDisplayInfoSingleton.jclass, "jm_getLastHeight_0", GameTickDisplayInfoSingleton.jvm_getLastHeight_0)

GameTickDisplayInfoSingleton.jvm_getLastHalfWidth_0 <- function(this) {
        return(this$lastHalfWidth)
}
JR.defineMethod(GameTickDisplayInfoSingleton.jclass, "jm_getLastHalfWidth_0", GameTickDisplayInfoSingleton.jvm_getLastHalfWidth_0)

GameTickDisplayInfoSingleton.jvm_getLastHalfHeight_0 <- function(this) {
        return(this$lastHalfHeight)
}
JR.defineMethod(GameTickDisplayInfoSingleton.jclass, "jm_getLastHalfHeight_0", GameTickDisplayInfoSingleton.jvm_getLastHalfHeight_0)



