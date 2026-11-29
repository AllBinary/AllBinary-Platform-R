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
# package org.allbinary.game.ag.layer.hud.basic.notification

GameNotificationHud.jclass <- JR.newClass("GameNotificationHud", function() BasicHud.jclass, function() list(GameNotificationListenerInterface.jclass),
    list(METHOD_NAME = NULL, lastGameNotificationEvent = NULL), FALSE)
GameNotificationHud.jcell_NULL_GAME_NOTIFICATION <- NULL
GameNotificationHud.jclinitDone <- FALSE
GameNotificationHud.jclinit <- function() {
    if (!GameNotificationHud.jclinitDone) {
        GameNotificationHud.jclinitDone <<- TRUE
        GameNotificationHud.jcell_NULL_GAME_NOTIFICATION <<- GameNotificationHud.jnew_4(JR.get(BasicHudFactory.jm_getInstance_0(), "TOPCENTER"), JR.get(BasicHudFactory.jm_getInstance_0(), "HORIZONTAL"), 0, JR.get(BasicColorFactory.jm_getInstance_0(), "RED"))
    }
    invisible(NULL)
}
GameNotificationHud.jstatic_NULL_GAME_NOTIFICATION <- function() { GameNotificationHud.jclinit(); GameNotificationHud.jcell_NULL_GAME_NOTIFICATION }
GameNotificationHud.jsetstatic_NULL_GAME_NOTIFICATION <- function(jvalue) { GameNotificationHud.jclinit(); GameNotificationHud.jcell_NULL_GAME_NOTIFICATION <<- jvalue; invisible(jvalue) }

GameNotificationHud.jfields <- function(this) {
    this$METHOD_NAME <- "onGameNotificationEvent"
    this$lastGameNotificationEvent <- GameNotification.jstatic_NULL_GAME_NOTIFICATION_EVENT()
    invisible(NULL)
}

GameNotificationHud.jinit_4 <- function(this, location, direction, bufferZone, basicColor) {
        BasicHud.jinit_4(this, location, direction, bufferZone, basicColor)
        GameNotificationHud.jfields(this)
    invisible(this)
}
GameNotificationHud.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(GameNotificationHud.jclass); GameNotificationHud.jinit_4(this, jp1, jp2, jp3, jp4); this }

GameNotificationHud.jvm_onEvent_1 <- function(this, eventObject) {
        ForcedLogUtil.jm_log_2(JR.get(EventStrings.jm_getInstance_0(), "PERFORMANCE_MESSAGE"), this)
}
JR.defineMethod(GameNotificationHud.jclass, "jm_onEvent_1", GameNotificationHud.jvm_onEvent_1)

GameNotificationHud.jvm_onGameNotificationEvent_1 <- function(this, gameNotificationEvent) {
        if (!JR.same(this$lastGameNotificationEvent, gameNotificationEvent)) {
            this$lastGameNotificationEvent <- gameNotificationEvent
            JR.send(this$logUtil, "jm_putF_3", JR.send(gameNotificationEvent, "jm_getString_0"), this, this$METHOD_NAME)
        }
        JR.send(this, "jm_add_4", JR.send(gameNotificationEvent, "jm_getString_0"), JR.send(gameNotificationEvent, "jm_getSeconds_0"), JR.send(gameNotificationEvent, "jm_getBasicColorP_0"), JR.send(gameNotificationEvent, "jm_getPermanent_0"))
}
JR.defineMethod(GameNotificationHud.jclass, "jm_onGameNotificationEvent_1", GameNotificationHud.jvm_onGameNotificationEvent_1)

GameNotificationHud.jvm_add_4 <- function(this, string, seconds, basicColor, permanent) {
}
JR.defineMethod(GameNotificationHud.jclass, "jm_add_4", GameNotificationHud.jvm_add_4)

GameNotificationHud.jvm_processTick_0 <- function(this) {
}
JR.defineMethod(GameNotificationHud.jclass, "jm_processTick_0", GameNotificationHud.jvm_processTick_0)

GameNotificationHud.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(GameNotificationHud.jclass, "jm_paint_1", GameNotificationHud.jvm_paint_1)

GameNotificationHud.jvm_clear_0 <- function(this) {
}
JR.defineMethod(GameNotificationHud.jclass, "jm_clear_0", GameNotificationHud.jvm_clear_0)



