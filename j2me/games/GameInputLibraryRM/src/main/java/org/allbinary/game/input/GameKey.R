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

GameKey.jclass <- JR.newClass("GameKey", function() Input.jclass, function() list(),
    list(), FALSE)
GameKey.jcell_NULL_GAME_KEY <- NULL
GameKey.jclinitDone <- FALSE
GameKey.jclinit <- function() {
    if (!GameKey.jclinitDone) {
        GameKey.jclinitDone <<- TRUE
        GameKey.jcell_NULL_GAME_KEY <<- GameKey.jnew_2(JR.i32(-1), JR.get(StringUtil.jm_getInstance_0(), "NULL_STRING"))
    }
    invisible(NULL)
}
GameKey.jstatic_NULL_GAME_KEY <- function() { GameKey.jclinit(); GameKey.jcell_NULL_GAME_KEY }
GameKey.jsetstatic_NULL_GAME_KEY <- function(jvalue) { GameKey.jclinit(); GameKey.jcell_NULL_GAME_KEY <<- jvalue; invisible(jvalue) }

GameKey.jfields <- function(this) {
    invisible(NULL)
}

GameKey.jinit_2 <- function(this, key, name) {
        Input.jinit_2(this, key, name)
        GameKey.jfields(this)
    invisible(this)
}
GameKey.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GameKey.jclass); GameKey.jinit_2(this, jp1, jp2); this }

GameKey.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", "GameKey "), "jm_append_1", JR.sendSuper(GameKey.jclass, this, "jm_toString_0"))))
}
JR.defineMethod(GameKey.jclass, "jm_toString_0", GameKey.jvm_toString_0)



