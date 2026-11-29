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
# package org.allbinary.game.state

GameState.jclass <- JR.newClass("GameState", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
GameState.jclinitDone <- FALSE
GameState.jclinit <- function() {
    if (!GameState.jclinitDone) {
        GameState.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameState.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

GameState.jinit_2 <- function(this, name, state) {
    JObject.jinit_0(this)
    GameState.jfields(this)
        this$name <- name
    invisible(this)
}
GameState.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GameState.jclass); GameState.jinit_2(this, jp1, jp2); this }

GameState.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(GameState.jclass, "jm_toString_0", GameState.jvm_toString_0)



