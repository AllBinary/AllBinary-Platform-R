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
# package org.allbinary.input.automation.module.game.skill

GameSkill.jclass <- JR.newClass("GameSkill", function() JObject.jclass, function() list(),
    list(gameSkillType = NULL, extra = NULL, time = 0, vector = NULL, GAME_SKILL_LABEL = NULL, EXTRA_LABEL = NULL, TIME_LABEL = NULL), FALSE)
GameSkill.jcell_hashMap <- NULL
GameSkill.jclinitDone <- FALSE
GameSkill.jclinit <- function() {
    if (!GameSkill.jclinitDone) {
        GameSkill.jclinitDone <<- TRUE
        GameSkill.jcell_hashMap <<- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
    }
    invisible(NULL)
}
GameSkill.jstatic_hashMap <- function() { GameSkill.jclinit(); GameSkill.jcell_hashMap }
GameSkill.jsetstatic_hashMap <- function(jvalue) { GameSkill.jclinit(); GameSkill.jcell_hashMap <<- jvalue; invisible(jvalue) }

GameSkill.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$GAME_SKILL_LABEL <- "GameSkill: "
    this$EXTRA_LABEL <- "Extra: "
    this$TIME_LABEL <- "Time: "
    invisible(NULL)
}

GameSkill.jinit_3 <- function(this, gameSkillType, extra, time) {
    JObject.jinit_0(this)
    GameSkill.jfields(this)
        JR.send(this, "jm_setGameSkillType_1", gameSkillType)
        JR.send(this, "jm_setExtra_1", extra)
        JR.send(this, "jm_setTime_1", time)
        this$vector <- BasicArrayListD.jnew_0()
        JR.send(GameSkill.jstatic_hashMap(), "jm_put_2", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(JR.send(this, "jm_getGameSkillType_0"), "jm_getName_0")), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", extra)), this)
    invisible(this)
}
GameSkill.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(GameSkill.jclass); GameSkill.jinit_3(this, jp1, jp2, jp3); this }

GameSkill.jvm_getGameSkillType_0 <- function(this) {
        return(this$gameSkillType)
}
JR.defineMethod(GameSkill.jclass, "jm_getGameSkillType_0", GameSkill.jvm_getGameSkillType_0)

GameSkill.jvm_setGameSkillType_1 <- function(this, gameSkillType) {
        this$gameSkillType <- gameSkillType
}
JR.defineMethod(GameSkill.jclass, "jm_setGameSkillType_1", GameSkill.jvm_setGameSkillType_1)

GameSkill.jvm_getExtra_0 <- function(this) {
        return(this$extra)
}
JR.defineMethod(GameSkill.jclass, "jm_getExtra_0", GameSkill.jvm_getExtra_0)

GameSkill.jvm_setExtra_1 <- function(this, extra) {
        this$extra <- extra
}
JR.defineMethod(GameSkill.jclass, "jm_setExtra_1", GameSkill.jvm_setExtra_1)

GameSkill.jvm_getTime_0 <- function(this) {
        return(this$time)
}
JR.defineMethod(GameSkill.jclass, "jm_getTime_0", GameSkill.jvm_getTime_0)

GameSkill.jvm_setTime_1 <- function(this, time) {
        this$time <- time
}
JR.defineMethod(GameSkill.jclass, "jm_setTime_1", GameSkill.jvm_setTime_1)

GameSkill.jvm_addProperty_1 <- function(this, gameSkillPropertyInterface) {
        JR.send(this$vector, "jm_add_1", gameSkillPropertyInterface)
}
JR.defineMethod(GameSkill.jclass, "jm_addProperty_1", GameSkill.jvm_addProperty_1)

GameSkill.jvm_getProperties_0 <- function(this) {
        return(this$vector)
}
JR.defineMethod(GameSkill.jclass, "jm_getProperties_0", GameSkill.jvm_getProperties_0)

GameSkill.jm_getInstance_2 <- function(gameSkillType, extra) {
        return(JR.send(GameSkill.jstatic_hashMap(), "jm_get_1", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(gameSkillType, "jm_getName_0")), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "SPACE")), "jm_append_1", extra))))
}

GameSkill.jvm_toString_0 <- function(this) {
        commonSeps <- CommonSeps.jm_getInstance_0()
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", this$GAME_SKILL_LABEL)
        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getGameSkillType_0")))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", this$EXTRA_LABEL)
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getExtra_0"))
        JR.send(stringBuffer, "jm_append_1", JR.get(commonSeps, "SPACE"))
        JR.send(stringBuffer, "jm_append_1", this$TIME_LABEL)
        JR.send(stringBuffer, "jm_appendlong_1", JR.send(this, "jm_getTime_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(GameSkill.jclass, "jm_toString_0", GameSkill.jvm_toString_0)



