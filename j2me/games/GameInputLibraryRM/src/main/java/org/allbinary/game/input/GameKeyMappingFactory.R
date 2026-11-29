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

GameKeyMappingFactory.jclass <- JR.newClass("GameKeyMappingFactory", function() JObject.jclass, function() list(),
    list(intKeyToGameKey = NULL), FALSE)
GameKeyMappingFactory.jcell_instance <- NULL
GameKeyMappingFactory.jclinitDone <- FALSE
GameKeyMappingFactory.jclinit <- function() {
    if (!GameKeyMappingFactory.jclinitDone) {
        GameKeyMappingFactory.jclinitDone <<- TRUE
        GameKeyMappingFactory.jcell_instance <<- JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT")
    }
    invisible(NULL)
}
GameKeyMappingFactory.jstatic_instance <- function() { GameKeyMappingFactory.jclinit(); GameKeyMappingFactory.jcell_instance }
GameKeyMappingFactory.jsetstatic_instance <- function(jvalue) { GameKeyMappingFactory.jclinit(); GameKeyMappingFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameKeyMappingFactory.jfields <- function(this) {
    this$intKeyToGameKey <- JR.newArray(NULL, JR.get(InputFactory.jm_getInstance_0(), "MAX"))
    invisible(NULL)
}

GameKeyMappingFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameKeyMappingFactory.jfields(this)
        gameKeyFactory <- GameKeyFactory.jm_getInstance_0()
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "NONE"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "UP"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "DOWN"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "LEFT"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "RIGHT"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "KEY_POUND"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "KEY_STAR"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "KEY_NUM0"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "KEY_NUM1"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "KEY_NUM2"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "KEY_NUM3"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "KEY_NUM4"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "KEY_NUM5"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "KEY_NUM6"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "KEY_NUM7"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "KEY_NUM8"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "KEY_NUM9"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "GAME_A"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "GAME_B"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "GAME_C"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "GAME_D"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "FIRE"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "LEVEL_DOWN"))
        JR.send(this, "jm_setGameKey_1", JR.get(gameKeyFactory, "LEVEL_UP"))
    invisible(this)
}
GameKeyMappingFactory.jnew_0 <- function() { this <- JR.newObject(GameKeyMappingFactory.jclass); GameKeyMappingFactory.jinit_0(this); this }

GameKeyMappingFactory.jm_getInstance_0 <- function() {
        if (JR.same(GameKeyMappingFactory.jstatic_instance(), JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))) {
            GameKeyMappingFactory.jsetstatic_instance(GameKeyMappingFactory.jnew_0())
        }
        return(GameKeyMappingFactory.jstatic_instance())
}

GameKeyMappingFactory.jvm_getGameKey_1 <- function(this, key) {
        return(JR.aget(this$intKeyToGameKey, key))
}
JR.defineMethod(GameKeyMappingFactory.jclass, "jm_getGameKey_1", GameKeyMappingFactory.jvm_getGameKey_1)

GameKeyMappingFactory.jvm_setGameKey_1 <- function(this, gameKey) {
        JR.aset(this$intKeyToGameKey, JR.send(gameKey, "jm_getId_0"), gameKey)
}
JR.defineMethod(GameKeyMappingFactory.jclass, "jm_setGameKey_1", GameKeyMappingFactory.jvm_setGameKey_1)



