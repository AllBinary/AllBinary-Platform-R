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

PlayerGameInput.jclass <- JR.newClass("PlayerGameInput", function() GameInput.jclass, function() list(GameKeyEventListenerInterface.jclass),
    list(gameInputStrings = NULL, playerInputId = 0), FALSE)
PlayerGameInput.jclinitDone <- FALSE
PlayerGameInput.jclinit <- function() {
    if (!PlayerGameInput.jclinitDone) {
        PlayerGameInput.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PlayerGameInput.jfields <- function(this) {
    this$gameInputStrings <- GameInputStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

PlayerGameInput.jinit_3 <- function(this, gameKeyEventList, removalGameKeyEventList, playerInputId) {
        GameInput.jinit_2(this, gameKeyEventList, removalGameKeyEventList)
        PlayerGameInput.jfields(this)
        this$playerInputId <- playerInputId
    invisible(this)
}
PlayerGameInput.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(PlayerGameInput.jclass); PlayerGameInput.jinit_3(this, jp1, jp2, jp3); this }

PlayerGameInput.jvm_onPressGameKeyEvent_1 <- function(this, gameKeyEvent) {
        JR.send(this, "jm_add_1", gameKeyEvent)
        JR.send(this, "jm_addForRemoval_1", gameKeyEvent)
}
JR.defineMethod(PlayerGameInput.jclass, "jm_onPressGameKeyEvent_1", PlayerGameInput.jvm_onPressGameKeyEvent_1)

PlayerGameInput.jvm_onDownGameKeyEvent_1 <- function(this, gameKeyEvent) {
        JR.send(this, "jm_add_1", gameKeyEvent)
}
JR.defineMethod(PlayerGameInput.jclass, "jm_onDownGameKeyEvent_1", PlayerGameInput.jvm_onDownGameKeyEvent_1)

PlayerGameInput.jvm_onDownKeyEvent_1 <- function(this, gameKeyEvent) {
        JR.send(this, "jm_add_1", gameKeyEvent)
        JR.send(this, "jm_addForRemoval_1", gameKeyEvent)
}
JR.defineMethod(PlayerGameInput.jclass, "jm_onDownKeyEvent_1", PlayerGameInput.jvm_onDownKeyEvent_1)

PlayerGameInput.jvm_onDownKey_1 <- function(this, gameKeyEvent) {
        PreLogUtil.jm_put_3(JR.toString(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), "jm_append_1", JR.toString(gameKeyEvent))), this, JR.get(this$gameInputStrings, "ON_DOWN_GAME_KEY"))
}
JR.defineMethod(PlayerGameInput.jclass, "jm_onDownKey_1", PlayerGameInput.jvm_onDownKey_1)

PlayerGameInput.jvm_onUpGameKeyEvent_1 <- function(this, gameKeyEvent) {
        JR.send(this, "jm_addForRemoval_1", gameKeyEvent)
}
JR.defineMethod(PlayerGameInput.jclass, "jm_onUpGameKeyEvent_1", PlayerGameInput.jvm_onUpGameKeyEvent_1)

PlayerGameInput.jvm_onUpKeyEvent_1 <- function(this, gameKeyEvent) {
}
JR.defineMethod(PlayerGameInput.jclass, "jm_onUpKeyEvent_1", PlayerGameInput.jvm_onUpKeyEvent_1)

PlayerGameInput.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(PlayerGameInput.jclass, "jm_onEvent_1", PlayerGameInput.jvm_onEvent_1)

PlayerGameInput.jvm_getPlayerInputId_0 <- function(this) {
        return(this$playerInputId)
}
JR.defineMethod(PlayerGameInput.jclass, "jm_getPlayerInputId_0", PlayerGameInput.jvm_getPlayerInputId_0)



