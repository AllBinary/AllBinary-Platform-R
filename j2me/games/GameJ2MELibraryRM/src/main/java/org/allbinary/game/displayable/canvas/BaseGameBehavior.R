# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.game.displayable.canvas

BaseGameBehavior.jclass <- JR.newClass("BaseGameBehavior", function() DemoGameBehavior.jclass, function() list(),
    list(), FALSE)
BaseGameBehavior.jcell_instanceC <- NULL
BaseGameBehavior.jclinitDone <- FALSE
BaseGameBehavior.jclinit <- function() {
    if (!BaseGameBehavior.jclinitDone) {
        BaseGameBehavior.jclinitDone <<- TRUE
        BaseGameBehavior.jcell_instanceC <<- BaseGameBehavior.jnew_0()
    }
    invisible(NULL)
}
BaseGameBehavior.jstatic_instanceC <- function() { BaseGameBehavior.jclinit(); BaseGameBehavior.jcell_instanceC }
BaseGameBehavior.jsetstatic_instanceC <- function(jvalue) { BaseGameBehavior.jclinit(); BaseGameBehavior.jcell_instanceC <<- jvalue; invisible(jvalue) }

BaseGameBehavior.jfields <- function(this) {
    invisible(NULL)
}
BaseGameBehavior.jinit_0 <- function(this) {
    DemoGameBehavior.jinit_0(this)
    BaseGameBehavior.jfields(this)
    invisible(this)
}
BaseGameBehavior.jnew_0 <- function() { this <- JR.newObject(BaseGameBehavior.jclass); BaseGameBehavior.jinit_0(this); this }

BaseGameBehavior.jm_getInstance_0 <- function() {
        return(BaseGameBehavior.jstatic_instanceC())
}

BaseGameBehavior.jvm_init_0 <- function(this) {
        gameAdState <- JR.send(GameAdStateFactory.jm_getInstance_0(), "jm_getCurrentInstance_0")
        JR.send(gameAdState, "jm_playingAdState_0")
}
JR.defineMethod(BaseGameBehavior.jclass, "jm_init_0", BaseGameBehavior.jvm_init_0)

BaseGameBehavior.jvm_pause_1 <- function(this, allBinaryGameCanvas) {
        features <- Features.jm_getInstance_0()
        if (JR.send(features, "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL_AS_GAME_THREAD"))) {
            currentDisplayableFactory <- CurrentDisplayableFactory.jm_getInstance_0()
            JR.send(currentDisplayableFactory, "jm_setRunnable_1", JR.get(allBinaryGameCanvas, "gamePauseRunnable"))
        }
}
JR.defineMethod(BaseGameBehavior.jclass, "jm_pause_1", BaseGameBehavior.jvm_pause_1)

BaseGameBehavior.jvm_unPause_1 <- function(this, allBinaryGameCanvas) {
        if (JR.send(Features.jm_getInstance_0(), "jm_isDefault_1", JR.get(OpenGLFeatureFactory.jm_getInstance_0(), "OPENGL_AS_GAME_THREAD"))) {
            currentDisplayableFactory <- CurrentDisplayableFactory.jm_getInstance_0()
            JR.send(currentDisplayableFactory, "jm_setRunnable_1", JR.get(allBinaryGameCanvas, "gameRunnable"))
            JR.send(currentDisplayableFactory, "jm_setDisplayable_1", allBinaryGameCanvas)
        }
}
JR.defineMethod(BaseGameBehavior.jclass, "jm_unPause_1", BaseGameBehavior.jvm_unPause_1)

BaseGameBehavior.jvm_updateTouch_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_updateTouch2_0")
}
JR.defineMethod(BaseGameBehavior.jclass, "jm_updateTouch_1", BaseGameBehavior.jvm_updateTouch_1)

BaseGameBehavior.jvm_updateScreenButtonPaintable_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_updateScreenButtonPaintable2_0")
}
JR.defineMethod(BaseGameBehavior.jclass, "jm_updateScreenButtonPaintable_1", BaseGameBehavior.jvm_updateScreenButtonPaintable_1)

BaseGameBehavior.jvm_setGameState_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_updateGameState_0")
}
JR.defineMethod(BaseGameBehavior.jclass, "jm_setGameState_1", BaseGameBehavior.jvm_setGameState_1)

BaseGameBehavior.jvm_removeAllGameKeyInputListeners_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_removeAllGameKeyInputListeners2_0")
}
JR.defineMethod(BaseGameBehavior.jclass, "jm_removeAllGameKeyInputListeners_1", BaseGameBehavior.jvm_removeAllGameKeyInputListeners_1)

BaseGameBehavior.jvm_updateEndGameProcessor_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_updateEndGameProcessor2_0")
}
JR.defineMethod(BaseGameBehavior.jclass, "jm_updateEndGameProcessor_1", BaseGameBehavior.jvm_updateEndGameProcessor_1)

BaseGameBehavior.jvm_buildGame_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_buildGame2_0")
}
JR.defineMethod(BaseGameBehavior.jclass, "jm_buildGame_1", BaseGameBehavior.jvm_buildGame_1)

BaseGameBehavior.jvm_run_1 <- function(this, allBinaryGameCanvas) {
        JR.send(allBinaryGameCanvas, "jm_run2_0")
}
JR.defineMethod(BaseGameBehavior.jclass, "jm_run_1", BaseGameBehavior.jvm_run_1)

BaseGameBehavior.jvm_setHighScore_6 <- function(this, abeClientInformation, allBinaryGameCanvas, name, score, autoSubmit, isLast) {
        JR.send(allBinaryGameCanvas, "jm_setHighScore2_5", abeClientInformation, name, score, autoSubmit, isLast)
}
JR.defineMethod(BaseGameBehavior.jclass, "jm_setHighScore_6", BaseGameBehavior.jvm_setHighScore_6)



