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
# package org.allbinary.game

GameTypeFactory.jclass <- JR.newClass("GameTypeFactory", function() JObject.jclass, function() list(),
    list(NULL_GAME_TYPE_ARRAY = NULL, NONE = NULL, SINGLE_PLAYER = NULL, MULTI_PLAYER = NULL, BOT = NULL), FALSE)
GameTypeFactory.jcell_instance <- NULL
GameTypeFactory.jclinitDone <- FALSE
GameTypeFactory.jclinit <- function() {
    if (!GameTypeFactory.jclinitDone) {
        GameTypeFactory.jclinitDone <<- TRUE
        GameTypeFactory.jcell_instance <<- GameTypeFactory.jnew_0()
    }
    invisible(NULL)
}
GameTypeFactory.jstatic_instance <- function() { GameTypeFactory.jclinit(); GameTypeFactory.jcell_instance }
GameTypeFactory.jsetstatic_instance <- function(jvalue) { GameTypeFactory.jclinit(); GameTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameTypeFactory.jfields <- function(this) {
    this$NULL_GAME_TYPE_ARRAY <- JR.newArray(NULL, 0)
    this$NONE <- GameType.jnew_1(JR.get(StringUtil.jm_getInstance_0(), "NULL_STRING"))
    this$SINGLE_PLAYER <- GameType.jnew_1("Single Player")
    this$MULTI_PLAYER <- GameType.jnew_1("Multi Player")
    this$BOT <- GameType.jnew_1("Artificial Player")
    invisible(NULL)
}
GameTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameTypeFactory.jfields(this)
    invisible(this)
}
GameTypeFactory.jnew_0 <- function() { this <- JR.newObject(GameTypeFactory.jclass); GameTypeFactory.jinit_0(this); this }

GameTypeFactory.jm_getInstance_0 <- function() {
        return(GameTypeFactory.jstatic_instance())
}



