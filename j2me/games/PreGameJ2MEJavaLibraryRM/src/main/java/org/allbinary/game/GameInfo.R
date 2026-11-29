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

GameInfo.jclass <- JR.newClass("GameInfo", function() JObject.jclass, function() list(),
    list(logUtil = NULL, gameInfoData = NULL, gameType = NULL, gameMode = NULL, playerType = NULL, highestLevel = 0, currentLevel = 0, NEW_LEVEL = NULL, SET_CURRENT_LEVEL = NULL, NEXT_GAME_LEVEL = NULL), FALSE)
GameInfo.jcell_NONE <- NULL
GameInfo.jcell_LEVEL_NAME <- NULL
GameInfo.jclinitDone <- FALSE
GameInfo.jclinit <- function() {
    if (!GameInfo.jclinitDone) {
        GameInfo.jclinitDone <<- TRUE
        GameInfo.jcell_NONE <<- GameInfo.jnew_5(JR.get(GameTypeFactory.jm_getInstance_0(), "NONE"), GameMode.jstatic_NONE(), JR.get(PlayerTypesFactory.jm_getInstance_0(), "PLAYER_TYPE_ONE"), JR.i32(-1), JR.i32(-1))
        GameInfo.jcell_LEVEL_NAME <<- "LEVEL"
    }
    invisible(NULL)
}
GameInfo.jstatic_NONE <- function() { GameInfo.jclinit(); GameInfo.jcell_NONE }
GameInfo.jsetstatic_NONE <- function(jvalue) { GameInfo.jclinit(); GameInfo.jcell_NONE <<- jvalue; invisible(jvalue) }
GameInfo.jstatic_LEVEL_NAME <- function() { GameInfo.jclinit(); GameInfo.jcell_LEVEL_NAME }
GameInfo.jsetstatic_LEVEL_NAME <- function(jvalue) { GameInfo.jclinit(); GameInfo.jcell_LEVEL_NAME <<- jvalue; invisible(jvalue) }

GameInfo.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$gameInfoData <- GameInfoData.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$NEW_LEVEL <- "New Level: "
    this$SET_CURRENT_LEVEL <- "setCurrentLevel"
    this$NEXT_GAME_LEVEL <- "nextGameLevel"
    invisible(NULL)
}

GameInfo.jinit_5 <- function(this, gameType, gameMode, playerType, highestLevel, currentLevel) {
    JObject.jinit_0(this)
    GameInfo.jfields(this)
        this$gameType <- gameType
        this$gameMode <- gameMode
        JR.send(this, "jm_setHighestLevel_1", highestLevel)
        this$currentLevel <- currentLevel
        this$playerType <- playerType
    invisible(this)
}
GameInfo.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(GameInfo.jclass); GameInfo.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

GameInfo.jvm_getGameType_0 <- function(this) {
        return(this$gameType)
}
JR.defineMethod(GameInfo.jclass, "jm_getGameType_0", GameInfo.jvm_getGameType_0)

GameInfo.jvm_getGameMode_0 <- function(this) {
        return(this$gameMode)
}
JR.defineMethod(GameInfo.jclass, "jm_getGameMode_0", GameInfo.jvm_getGameMode_0)

GameInfo.jvm_getPlayerType_0 <- function(this) {
        return(this$playerType)
}
JR.defineMethod(GameInfo.jclass, "jm_getPlayerType_0", GameInfo.jvm_getPlayerType_0)

GameInfo.jvm_getHighestLevel_0 <- function(this) {
        return(this$highestLevel)
}
JR.defineMethod(GameInfo.jclass, "jm_getHighestLevel_0", GameInfo.jvm_getHighestLevel_0)

GameInfo.jvm_setHighestLevel_1 <- function(this, highestLevel) {
        this$highestLevel <- highestLevel
}
JR.defineMethod(GameInfo.jclass, "jm_setHighestLevel_1", GameInfo.jvm_setHighestLevel_1)

GameInfo.jvm_getCurrentLevel_0 <- function(this) {
        return(this$currentLevel)
}
JR.defineMethod(GameInfo.jclass, "jm_getCurrentLevel_0", GameInfo.jvm_getCurrentLevel_0)

GameInfo.jvm_setCurrentLevel_1 <- function(this, currentLevel) {
        this$currentLevel <- currentLevel
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$NEW_LEVEL), "jm_appendint_1", JR.send(this, "jm_getCurrentLevel_0"))), this, this$SET_CURRENT_LEVEL)
}
JR.defineMethod(GameInfo.jclass, "jm_setCurrentLevel_1", GameInfo.jvm_setCurrentLevel_1)

GameInfo.jvm_nextGameLevel_0 <- function(this) {
        if (JR.send(this, "jm_getCurrentLevel_0") < JR.send(this, "jm_getHighestLevel_0")) {
            this$currentLevel <- JR.i32(this$currentLevel + 1)
        }
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "NEXT")), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", this$NEW_LEVEL), "jm_appendint_1", JR.send(this, "jm_getCurrentLevel_0"))), this, this$NEXT_GAME_LEVEL)
}
JR.defineMethod(GameInfo.jclass, "jm_nextGameLevel_0", GameInfo.jvm_nextGameLevel_0)

GameInfo.jvm_previousGameLevel_0 <- function(this) {
        if (JR.send(this, "jm_getCurrentLevel_0") > 1) {
            this$currentLevel <- JR.i32(this$currentLevel - 1)
        }
}
JR.defineMethod(GameInfo.jclass, "jm_previousGameLevel_0", GameInfo.jvm_previousGameLevel_0)

GameInfo.jvm_isLastLevel_0 <- function(this) {
        if (JR.send(this, "jm_getCurrentLevel_0") >= JR.send(this, "jm_getHighestLevel_0")) {
            return(TRUE)
        } else {
            return(FALSE)
        }
}
JR.defineMethod(GameInfo.jclass, "jm_isLastLevel_0", GameInfo.jvm_isLastLevel_0)

GameInfo.jvm_toHashtable_0 <- function(this) {
        hashtable <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashtable_0")
        JR.send(hashtable, "jm_put_2", JR.get(this$gameInfoData, "GAME_TYPE"), JR.toString(JR.send(this, "jm_getGameType_0")))
        JR.send(hashtable, "jm_put_2", JR.get(this$gameInfoData, "GAME_MODE"), JR.toString(this$gameMode))
        JR.send(hashtable, "jm_put_2", JR.get(this$gameInfoData, "PLAYER_TYPE"), JR.toString(this$playerType))
        JR.send(hashtable, "jm_put_2", JR.get(this$gameInfoData, "HIGHEST_LEVEL"), JR.str(JR.send(this, "jm_getHighestLevel_0")))
        JR.send(hashtable, "jm_put_2", JR.get(this$gameInfoData, "CURRENT_LEVEL"), JR.str(this$currentLevel))
        return(hashtable)
}
JR.defineMethod(GameInfo.jclass, "jm_toHashtable_0", GameInfo.jvm_toHashtable_0)

GameInfo.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        commonSeps <- CommonSeps.jm_getInstance_0()
        JR.send(stringBuffer, "jm_append_1", JR.get(this$gameInfoData, "GAME_TYPE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "EQUALS"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getGameType_0")))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$gameInfoData, "GAME_MODE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "EQUALS"))
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$gameMode))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$gameInfoData, "PLAYER_TYPE"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "EQUALS"))
        JR.send(stringBuffer, "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", this$playerType))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$gameInfoData, "HIGHEST_LEVEL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getHighestLevel_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "COMMA_SEP"))
        JR.send(stringBuffer, "jm_append_1", JR.get(this$gameInfoData, "CURRENT_LEVEL"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "EQUALS"))
        JR.send(stringBuffer, "jm_appendint_1", this$currentLevel)
        return(JR.toString(stringBuffer))
}
JR.defineMethod(GameInfo.jclass, "jm_toString_0", GameInfo.jvm_toString_0)



