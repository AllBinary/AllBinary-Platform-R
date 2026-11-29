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
# package org.allbinary.game.configuration.persistance

GameDifficultyFactory.jclass <- JR.newClass("GameDifficultyFactory", function() JObject.jclass, function() list(),
    list(level = 0), FALSE)
GameDifficultyFactory.jcell_instance <- NULL
GameDifficultyFactory.jclinitDone <- FALSE
GameDifficultyFactory.jclinit <- function() {
    if (!GameDifficultyFactory.jclinitDone) {
        GameDifficultyFactory.jclinitDone <<- TRUE
        GameDifficultyFactory.jcell_instance <<- GameDifficultyFactory.jnew_0()
    }
    invisible(NULL)
}
GameDifficultyFactory.jstatic_instance <- function() { GameDifficultyFactory.jclinit(); GameDifficultyFactory.jcell_instance }
GameDifficultyFactory.jsetstatic_instance <- function(jvalue) { GameDifficultyFactory.jclinit(); GameDifficultyFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameDifficultyFactory.jfields <- function(this) {
    this$level <- 0
    invisible(NULL)
}
GameDifficultyFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameDifficultyFactory.jfields(this)
    invisible(this)
}
GameDifficultyFactory.jnew_0 <- function() { this <- JR.newObject(GameDifficultyFactory.jclass); GameDifficultyFactory.jinit_0(this); this }

GameDifficultyFactory.jm_getInstance_0 <- function() {
        return(GameDifficultyFactory.jstatic_instance())
}

GameDifficultyFactory.jvm_setLevel_1 <- function(this, level) {
        this$level <- level
}
JR.defineMethod(GameDifficultyFactory.jclass, "jm_setLevel_1", GameDifficultyFactory.jvm_setLevel_1)

GameDifficultyFactory.jvm_getLevel_0 <- function(this) {
        return(this$level)
}
JR.defineMethod(GameDifficultyFactory.jclass, "jm_getLevel_0", GameDifficultyFactory.jvm_getLevel_0)



