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
# package org.allbinary.game.configuration

GameSpeed.jclass <- JR.newClass("GameSpeed", function() JObject.jclass, function() list(),
    list(), FALSE)
GameSpeed.jcell_instance <- NULL
GameSpeed.jclinitDone <- FALSE
GameSpeed.jclinit <- function() {
    if (!GameSpeed.jclinitDone) {
        GameSpeed.jclinitDone <<- TRUE
        GameSpeed.jcell_instance <<- GameSpeed.jnew_0()
    }
    invisible(NULL)
}
GameSpeed.jstatic_instance <- function() { GameSpeed.jclinit(); GameSpeed.jcell_instance }
GameSpeed.jsetstatic_instance <- function(jvalue) { GameSpeed.jclinit(); GameSpeed.jcell_instance <<- jvalue; invisible(jvalue) }

GameSpeed.jfields <- function(this) {
    invisible(NULL)
}
GameSpeed.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameSpeed.jfields(this)
    invisible(this)
}
GameSpeed.jnew_0 <- function() { this <- JR.newObject(GameSpeed.jclass); GameSpeed.jinit_0(this); this }

GameSpeed.jvm_getSpeed_0 <- function(this) {
        speedGameConfiguration <- JR.get(GameConfigurationCentral.jm_getInstance_0(), "SPEED")
        return((JR.i32(JR.i32(JR.send(JR.send(speedGameConfiguration, "jm_getMaxValue_0"), "jm_intValue_0") - JR.send(JR.send(speedGameConfiguration, "jm_getValue_0"), "jm_intValue_0")) + 1)))
}
JR.defineMethod(GameSpeed.jclass, "jm_getSpeed_0", GameSpeed.jvm_getSpeed_0)

GameSpeed.jvm_getDelay_0 <- function(this) {
        speedGameConfiguration <- JR.get(GameConfigurationCentral.jm_getInstance_0(), "SPEED")
        return(JR.imul(19, (JR.i32(JR.send(JR.send(speedGameConfiguration, "jm_getMaxValue_0"), "jm_intValue_0") - JR.send(JR.send(speedGameConfiguration, "jm_getValue_0"), "jm_intValue_0")))))
}
JR.defineMethod(GameSpeed.jclass, "jm_getDelay_0", GameSpeed.jvm_getDelay_0)

GameSpeed.jm_getInstance_0 <- function() {
        return(GameSpeed.jstatic_instance())
}



