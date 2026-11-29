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

GameKeyUtil.jclass <- JR.newClass("GameKeyUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
GameKeyUtil.jcell_instance <- NULL
GameKeyUtil.jclinitDone <- FALSE
GameKeyUtil.jclinit <- function() {
    if (!GameKeyUtil.jclinitDone) {
        GameKeyUtil.jclinitDone <<- TRUE
        GameKeyUtil.jcell_instance <<- GameKeyUtil.jnew_0()
    }
    invisible(NULL)
}
GameKeyUtil.jstatic_instance <- function() { GameKeyUtil.jclinit(); GameKeyUtil.jcell_instance }
GameKeyUtil.jsetstatic_instance <- function(jvalue) { GameKeyUtil.jclinit(); GameKeyUtil.jcell_instance <<- jvalue; invisible(jvalue) }

GameKeyUtil.jfields <- function(this) {
    invisible(NULL)
}
GameKeyUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameKeyUtil.jfields(this)
    invisible(this)
}
GameKeyUtil.jnew_0 <- function() { this <- JR.newObject(GameKeyUtil.jclass); GameKeyUtil.jinit_0(this); this }

GameKeyUtil.jvm_isDirectionKey_1 <- function(this, key) {
        if (key == Canvas.jstatic_UP() || key == Canvas.jstatic_DOWN() || key == Canvas.jstatic_LEFT() || key == Canvas.jstatic_RIGHT()) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(GameKeyUtil.jclass, "jm_isDirectionKey_1", GameKeyUtil.jvm_isDirectionKey_1)

GameKeyUtil.jm_getInstance_0 <- function() {
        return(GameKeyUtil.jstatic_instance())
}



