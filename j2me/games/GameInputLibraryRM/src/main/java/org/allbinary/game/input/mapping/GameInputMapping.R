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
# package org.allbinary.game.input.mapping

GameInputMapping.jclass <- JR.newClass("GameInputMapping", function() JObject.jclass, function() list(),
    list(name = NULL, gameKey = NULL), FALSE)
GameInputMapping.jclinitDone <- FALSE
GameInputMapping.jclinit <- function() {
    if (!GameInputMapping.jclinitDone) {
        GameInputMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameInputMapping.jfields <- function(this) {
    this$name <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    this$gameKey <- GameKey.jstatic_NULL_GAME_KEY()
    invisible(NULL)
}

GameInputMapping.jinit_2 <- function(this, name, gameKey) {
    JObject.jinit_0(this)
    GameInputMapping.jfields(this)
        JR.send(this, "jm_setName_1", name)
        JR.send(this, "jm_setGameKey_1", gameKey)
    invisible(this)
}
GameInputMapping.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(GameInputMapping.jclass); GameInputMapping.jinit_2(this, jp1, jp2); this }

GameInputMapping.jvm_setGameKey_1 <- function(this, gameKey) {
        this$gameKey <- gameKey
}
JR.defineMethod(GameInputMapping.jclass, "jm_setGameKey_1", GameInputMapping.jvm_setGameKey_1)

GameInputMapping.jvm_getGameKey_0 <- function(this) {
        return(this$gameKey)
}
JR.defineMethod(GameInputMapping.jclass, "jm_getGameKey_0", GameInputMapping.jvm_getGameKey_0)

GameInputMapping.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(GameInputMapping.jclass, "jm_setName_1", GameInputMapping.jvm_setName_1)

GameInputMapping.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(GameInputMapping.jclass, "jm_getName_0", GameInputMapping.jvm_getName_0)



