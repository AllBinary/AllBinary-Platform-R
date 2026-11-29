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

GameNotification.jclass <- JR.newClass("GameNotification", function() JObject.jclass, function() list(),
    list(stringList = NULL, timeList = NULL, colorList = NULL), FALSE)
GameNotification.jcell_NULL_GAME_NOTIFICATION_EVENT <- NULL
GameNotification.jclinitDone <- FALSE
GameNotification.jclinit <- function() {
    if (!GameNotification.jclinitDone) {
        GameNotification.jclinitDone <<- TRUE
        GameNotification.jcell_NULL_GAME_NOTIFICATION_EVENT <<- GameNotificationEvent.jnew_5(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), 0, JR.get(BasicColorFactory.jm_getInstance_0(), "RED"), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_"))
    }
    invisible(NULL)
}
GameNotification.jstatic_NULL_GAME_NOTIFICATION_EVENT <- function() { GameNotification.jclinit(); GameNotification.jcell_NULL_GAME_NOTIFICATION_EVENT }
GameNotification.jsetstatic_NULL_GAME_NOTIFICATION_EVENT <- function(jvalue) { GameNotification.jclinit(); GameNotification.jcell_NULL_GAME_NOTIFICATION_EVENT <<- jvalue; invisible(jvalue) }

GameNotification.jfields <- function(this) {
    this$stringList <- BasicArrayListD.jnew_0()
    this$timeList <- BasicArrayListD.jnew_0()
    this$colorList <- BasicArrayListD.jnew_0()
    invisible(NULL)
}
GameNotification.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameNotification.jfields(this)
    invisible(this)
}
GameNotification.jnew_0 <- function() { this <- JR.newObject(GameNotification.jclass); GameNotification.jinit_0(this); this }

GameNotification.jvm_add_3 <- function(this, string, seconds, basicColor) {
        if (!JR.send(this$stringList, "jm_contains_1", string)) {
            JR.send(this$stringList, "jm_add_1", string)
            JR.send(this$timeList, "jm_add_1", seconds)
            JR.send(this$colorList, "jm_add_1", basicColor)
        }
}
JR.defineMethod(GameNotification.jclass, "jm_add_3", GameNotification.jvm_add_3)

GameNotification.jvm_clear_0 <- function(this) {
        JR.send(this$stringList, "jm_clear_0")
        JR.send(this$timeList, "jm_clear_0")
        JR.send(this$colorList, "jm_clear_0")
}
JR.defineMethod(GameNotification.jclass, "jm_clear_0", GameNotification.jvm_clear_0)

GameNotification.jvm_getSize_0 <- function(this) {
        return(JR.send(this$stringList, "jm_size_0"))
}
JR.defineMethod(GameNotification.jclass, "jm_getSize_0", GameNotification.jvm_getSize_0)



