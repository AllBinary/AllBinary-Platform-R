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

GameConfigurationGauge.jclass <- JR.newClass("GameConfigurationGauge", function() Gauge.jclass, function() list(),
    list(), FALSE)
GameConfigurationGauge.jclinitDone <- FALSE
GameConfigurationGauge.jclinit <- function() {
    if (!GameConfigurationGauge.jclinitDone) {
        GameConfigurationGauge.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameConfigurationGauge.jfields <- function(this) {
    invisible(NULL)
}

GameConfigurationGauge.jinit_1 <- function(this, gameConfiguration) {
        Gauge.jinit_4(this, JR.send(gameConfiguration, "jm_getName_0"), JR.send(JR.send(gameConfiguration, "jm_isModifiable_0"), "jm_booleanValue_0"), JR.i32(JR.send(JR.send(gameConfiguration, "jm_getMaxValue_0"), "jm_intValue_0") - JR.send(JR.send(gameConfiguration, "jm_getMinValue_0"), "jm_intValue_0")), JR.i32(JR.send(JR.send(gameConfiguration, "jm_getValue_0"), "jm_intValue_0") - JR.send(JR.send(gameConfiguration, "jm_getMinValue_0"), "jm_intValue_0")))
        GameConfigurationGauge.jfields(this)
    invisible(this)
}
GameConfigurationGauge.jnew_1 <- function(jp1) { this <- JR.newObject(GameConfigurationGauge.jclass); GameConfigurationGauge.jinit_1(this, jp1); this }



