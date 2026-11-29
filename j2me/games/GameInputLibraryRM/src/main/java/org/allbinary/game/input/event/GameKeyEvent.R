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

GameKeyEvent.jclass <- JR.newClass("GameKeyEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(sourceId = 0, repeated = FALSE, key = 0, gameActionKey = 0, originalKey = 0), FALSE)
GameKeyEvent.jcell_NONE <- NULL
GameKeyEvent.jclinitDone <- FALSE
GameKeyEvent.jclinit <- function() {
    if (!GameKeyEvent.jclinitDone) {
        GameKeyEvent.jclinitDone <<- TRUE
        GameKeyEvent.jcell_NONE <<- GameKeyEvent.jnew_6(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"), JR.i32(-1), JR.i32(-1), JR.i32(-1), JR.i32(-1), FALSE)
    }
    invisible(NULL)
}
GameKeyEvent.jstatic_NONE <- function() { GameKeyEvent.jclinit(); GameKeyEvent.jcell_NONE }
GameKeyEvent.jsetstatic_NONE <- function(jvalue) { GameKeyEvent.jclinit(); GameKeyEvent.jcell_NONE <<- jvalue; invisible(jvalue) }

GameKeyEvent.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

GameKeyEvent.jinit_6 <- function(this, anyType, sourceId, originalKey, gameActionKey, key, repeated) {
        AllBinaryEventObject.jinit_1(this, anyType)
        GameKeyEvent.jfields(this)
        this$sourceId <- sourceId
        JR.send(this, "jm_setOriginalKey_1", originalKey)
        this$key <- key
        JR.send(this, "jm_setGameActionKey_1", gameActionKey)
        JR.send(this, "jm_setRepeatEvents_1", repeated)
    invisible(this)
}
GameKeyEvent.jnew_6 <- function(jp1, jp2, jp3, jp4, jp5, jp6) { this <- JR.newObject(GameKeyEvent.jclass); GameKeyEvent.jinit_6(this, jp1, jp2, jp3, jp4, jp5, jp6); this }

GameKeyEvent.jm_createEvent_3 <- function(anyType, sourceId, key) {
        return(GameKeyEvent.jnew_6(anyType, sourceId, 0, 0, key, FALSE))
}

GameKeyEvent.jvm_init_1 <- function(this, anyType) {
        JR.send(this, "jm_setSource_1", anyType)
}
JR.defineMethod(GameKeyEvent.jclass, "jm_init_1", GameKeyEvent.jvm_init_1)

GameKeyEvent.jvm_setRepeatEvents_1 <- function(this, repeated) {
        this$repeated <- repeated
}
JR.defineMethod(GameKeyEvent.jclass, "jm_setRepeatEvents_1", GameKeyEvent.jvm_setRepeatEvents_1)

GameKeyEvent.jvm_hasRepeatEvents_0 <- function(this) {
        return(this$repeated)
}
JR.defineMethod(GameKeyEvent.jclass, "jm_hasRepeatEvents_0", GameKeyEvent.jvm_hasRepeatEvents_0)

GameKeyEvent.jvm_getKey_0 <- function(this) {
        return(this$key)
}
JR.defineMethod(GameKeyEvent.jclass, "jm_getKey_0", GameKeyEvent.jvm_getKey_0)

GameKeyEvent.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "\nKey: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getKey_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(GameKeyEvent.jclass, "jm_toString_0", GameKeyEvent.jvm_toString_0)

GameKeyEvent.jvm_getOriginalKey_0 <- function(this) {
        return(this$originalKey)
}
JR.defineMethod(GameKeyEvent.jclass, "jm_getOriginalKey_0", GameKeyEvent.jvm_getOriginalKey_0)

GameKeyEvent.jvm_setOriginalKey_1 <- function(this, originalKey) {
        this$originalKey <- originalKey
}
JR.defineMethod(GameKeyEvent.jclass, "jm_setOriginalKey_1", GameKeyEvent.jvm_setOriginalKey_1)

GameKeyEvent.jvm_getGameActionKey_0 <- function(this) {
        return(this$gameActionKey)
}
JR.defineMethod(GameKeyEvent.jclass, "jm_getGameActionKey_0", GameKeyEvent.jvm_getGameActionKey_0)

GameKeyEvent.jvm_setGameActionKey_1 <- function(this, gameActionKey) {
        this$gameActionKey <- gameActionKey
}
JR.defineMethod(GameKeyEvent.jclass, "jm_setGameActionKey_1", GameKeyEvent.jvm_setGameActionKey_1)

GameKeyEvent.jvm_getSourceId_0 <- function(this) {
        return(this$sourceId)
}
JR.defineMethod(GameKeyEvent.jclass, "jm_getSourceId_0", GameKeyEvent.jvm_getSourceId_0)



