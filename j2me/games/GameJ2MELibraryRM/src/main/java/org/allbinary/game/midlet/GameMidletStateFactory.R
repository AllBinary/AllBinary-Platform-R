# Generated Code Do Not Modify
# package org.allbinary.game.midlet

GameMidletStateFactory.jclass <- JR.newClass("GameMidletStateFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, currentGameState = NULL), FALSE)
GameMidletStateFactory.jcell_INSTANCE <- NULL
GameMidletStateFactory.jclinitDone <- FALSE
GameMidletStateFactory.jclinit <- function() {
    if (!GameMidletStateFactory.jclinitDone) {
        GameMidletStateFactory.jclinitDone <<- TRUE
        GameMidletStateFactory.jcell_INSTANCE <<- GameMidletStateFactory.jnew_0()
    }
    invisible(NULL)
}
GameMidletStateFactory.jstatic_INSTANCE <- function() { GameMidletStateFactory.jclinit(); GameMidletStateFactory.jcell_INSTANCE }
GameMidletStateFactory.jsetstatic_INSTANCE <- function(jvalue) { GameMidletStateFactory.jclinit(); GameMidletStateFactory.jcell_INSTANCE <<- jvalue; invisible(jvalue) }

GameMidletStateFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$currentGameState <- JR.get(GameStateFactory.jm_getInstance_0(), "NO_GAME_STATE")
    invisible(NULL)
}

GameMidletStateFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameMidletStateFactory.jfields(this)
    invisible(this)
}
GameMidletStateFactory.jnew_0 <- function() { this <- JR.newObject(GameMidletStateFactory.jclass); GameMidletStateFactory.jinit_0(this); this }

GameMidletStateFactory.jm_getInstance_0 <- function() {
        return(GameMidletStateFactory.jstatic_INSTANCE())
}

GameMidletStateFactory.jvm_getCurrentGameState_0 <- function(this) {
        return(this$currentGameState)
}
JR.defineMethod(GameMidletStateFactory.jclass, "jm_getCurrentGameState_0", GameMidletStateFactory.jvm_getCurrentGameState_0)

GameMidletStateFactory.jvm_setCurrentGameState_1 <- function(this, currentGameState) {
        JR.send(this$logUtil, "jm_putF_3", JR.toString(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "CURRENT")), "jm_append_1", " GameState: "), "jm_append_1", JR.send(StringUtil.jm_getInstance_0(), "jm_toString_1", currentGameState))), this, "setCurrentGameState")
        this$currentGameState <- currentGameState
}
JR.defineMethod(GameMidletStateFactory.jclass, "jm_setCurrentGameState_1", GameMidletStateFactory.jvm_setCurrentGameState_1)



