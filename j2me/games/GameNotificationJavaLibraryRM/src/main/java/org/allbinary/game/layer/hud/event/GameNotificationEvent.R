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
# package org.allbinary.game.layer.hud.event

GameNotificationEvent.jclass <- JR.newClass("GameNotificationEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(string = NULL, seconds = NULL, basicColor = NULL, removeable = NULL), FALSE)
GameNotificationEvent.jclinitDone <- FALSE
GameNotificationEvent.jclinit <- function() {
    if (!GameNotificationEvent.jclinitDone) {
        GameNotificationEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameNotificationEvent.jfields <- function(this) {
    this$string <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
    invisible(NULL)
    this$basicColor <- JR.get(BasicColorFactory.jm_getInstance_0(), "BLACK")
    invisible(NULL)
    invisible(NULL)
}

GameNotificationEvent.jinit_5 <- function(this, anyType, string, seconds, basicColor, permanent) {
        AllBinaryEventObject.jinit_1(this, anyType)
        GameNotificationEvent.jfields(this)
        JR.send(this, "jm_setString_1", string)
        this$seconds <- seconds
        JR.send(this, "jm_setBasicColorP_1", basicColor)
        this$removeable <- permanent
    invisible(this)
}
GameNotificationEvent.jnew_5 <- function(jp1, jp2, jp3, jp4, jp5) { this <- JR.newObject(GameNotificationEvent.jclass); GameNotificationEvent.jinit_5(this, jp1, jp2, jp3, jp4, jp5); this }

GameNotificationEvent.jvm_getString_0 <- function(this) {
        return(this$string)
}
JR.defineMethod(GameNotificationEvent.jclass, "jm_getString_0", GameNotificationEvent.jvm_getString_0)

GameNotificationEvent.jvm_getSeconds_0 <- function(this) {
        return(this$seconds)
}
JR.defineMethod(GameNotificationEvent.jclass, "jm_getSeconds_0", GameNotificationEvent.jvm_getSeconds_0)

GameNotificationEvent.jvm_getBasicColorP_0 <- function(this) {
        return(this$basicColor)
}
JR.defineMethod(GameNotificationEvent.jclass, "jm_getBasicColorP_0", GameNotificationEvent.jvm_getBasicColorP_0)

GameNotificationEvent.jvm_getPermanent_0 <- function(this) {
        return(this$removeable)
}
JR.defineMethod(GameNotificationEvent.jclass, "jm_getPermanent_0", GameNotificationEvent.jvm_getPermanent_0)

GameNotificationEvent.jvm_setString_1 <- function(this, string) {
        this$string <- string
}
JR.defineMethod(GameNotificationEvent.jclass, "jm_setString_1", GameNotificationEvent.jvm_setString_1)

GameNotificationEvent.jvm_setBasicColorP_1 <- function(this, basicColor) {
        this$basicColor <- basicColor
}
JR.defineMethod(GameNotificationEvent.jclass, "jm_setBasicColorP_1", GameNotificationEvent.jvm_setBasicColorP_1)



