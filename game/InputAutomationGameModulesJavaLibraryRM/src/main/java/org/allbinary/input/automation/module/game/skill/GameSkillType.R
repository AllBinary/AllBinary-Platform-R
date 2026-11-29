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

GameSkillType.jclass <- JR.newClass("GameSkillType", function() JObject.jclass, function() list(),
    list(SPELL_GAME_SKILL_TYPE = NULL, name = NULL), FALSE)
GameSkillType.jcell_MANA <- NULL
GameSkillType.jcell_REPLENISH <- NULL
GameSkillType.jcell_TIMED <- NULL
GameSkillType.jcell_ATTACK <- NULL
GameSkillType.jcell_TRANSPORT <- NULL
GameSkillType.jclinitDone <- FALSE
GameSkillType.jclinit <- function() {
    if (!GameSkillType.jclinitDone) {
        GameSkillType.jclinitDone <<- TRUE
        GameSkillType.jcell_MANA <<- GameSkillType.jnew_1("Mana")
        GameSkillType.jcell_REPLENISH <<- GameSkillType.jnew_1("Replenish")
        GameSkillType.jcell_TIMED <<- GameSkillType.jnew_1("Timed")
        GameSkillType.jcell_ATTACK <<- GameSkillType.jnew_1("Attack")
        GameSkillType.jcell_TRANSPORT <<- GameSkillType.jnew_1("Transport")
    }
    invisible(NULL)
}
GameSkillType.jstatic_MANA <- function() { GameSkillType.jclinit(); GameSkillType.jcell_MANA }
GameSkillType.jsetstatic_MANA <- function(jvalue) { GameSkillType.jclinit(); GameSkillType.jcell_MANA <<- jvalue; invisible(jvalue) }
GameSkillType.jstatic_REPLENISH <- function() { GameSkillType.jclinit(); GameSkillType.jcell_REPLENISH }
GameSkillType.jsetstatic_REPLENISH <- function(jvalue) { GameSkillType.jclinit(); GameSkillType.jcell_REPLENISH <<- jvalue; invisible(jvalue) }
GameSkillType.jstatic_TIMED <- function() { GameSkillType.jclinit(); GameSkillType.jcell_TIMED }
GameSkillType.jsetstatic_TIMED <- function(jvalue) { GameSkillType.jclinit(); GameSkillType.jcell_TIMED <<- jvalue; invisible(jvalue) }
GameSkillType.jstatic_ATTACK <- function() { GameSkillType.jclinit(); GameSkillType.jcell_ATTACK }
GameSkillType.jsetstatic_ATTACK <- function(jvalue) { GameSkillType.jclinit(); GameSkillType.jcell_ATTACK <<- jvalue; invisible(jvalue) }
GameSkillType.jstatic_TRANSPORT <- function() { GameSkillType.jclinit(); GameSkillType.jcell_TRANSPORT }
GameSkillType.jsetstatic_TRANSPORT <- function(jvalue) { GameSkillType.jclinit(); GameSkillType.jcell_TRANSPORT <<- jvalue; invisible(jvalue) }

GameSkillType.jfields <- function(this) {
    this$SPELL_GAME_SKILL_TYPE <- "SpellGameSkillType: "
    invisible(NULL)
    invisible(NULL)
}

GameSkillType.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    GameSkillType.jfields(this)
        JR.send(this, "jm_setName_1", name)
    invisible(this)
}
GameSkillType.jnew_1 <- function(jp1) { this <- JR.newObject(GameSkillType.jclass); GameSkillType.jinit_1(this, jp1); this }

GameSkillType.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(GameSkillType.jclass, "jm_getName_0", GameSkillType.jvm_getName_0)

GameSkillType.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(GameSkillType.jclass, "jm_setName_1", GameSkillType.jvm_setName_1)

GameSkillType.jvm_toString_0 <- function(this) {
        return(JR.concat(JR.str(this$SPELL_GAME_SKILL_TYPE), JR.str(JR.send(this, "jm_getName_0"))))
}
JR.defineMethod(GameSkillType.jclass, "jm_toString_0", GameSkillType.jvm_toString_0)



