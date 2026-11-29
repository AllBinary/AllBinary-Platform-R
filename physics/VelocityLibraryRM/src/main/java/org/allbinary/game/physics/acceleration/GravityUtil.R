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
# package org.allbinary.game.physics.acceleration

GravityUtil.jclass <- JR.newClass("GravityUtil", function() JObject.jclass, function() list(),
    list(GAME_GRAVITY_VELOCITY = 0, MAX_GAME_VELOCITY = 0), FALSE)
GravityUtil.jcell_instance <- NULL
GravityUtil.jclinitDone <- FALSE
GravityUtil.jclinit <- function() {
    if (!GravityUtil.jclinitDone) {
        GravityUtil.jclinitDone <<- TRUE
        GravityUtil.jcell_instance <<- GravityUtil.jnew_0()
    }
    invisible(NULL)
}
GravityUtil.jstatic_instance <- function() { GravityUtil.jclinit(); GravityUtil.jcell_instance }
GravityUtil.jsetstatic_instance <- function(jvalue) { GravityUtil.jclinit(); GravityUtil.jcell_instance <<- jvalue; invisible(jvalue) }

GravityUtil.jfields <- function(this) {
    this$GAME_GRAVITY_VELOCITY <- 1800
    this$MAX_GAME_VELOCITY <- 18000
    invisible(NULL)
}
GravityUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GravityUtil.jfields(this)
    invisible(this)
}
GravityUtil.jnew_0 <- function() { this <- JR.newObject(GravityUtil.jclass); GravityUtil.jinit_0(this); this }

GravityUtil.jm_getInstance_0 <- function() {
        return(GravityUtil.jstatic_instance())
}

GravityUtil.jvm_process_2 <- function(this, velocityProperties, customGravity) {
        JR.send(JR.send(velocityProperties, "jm_getVelocityYBasicDecimalP_0"), "jm_addint_1", customGravity)
}
JR.defineMethod(GravityUtil.jclass, "jm_process_2", GravityUtil.jvm_process_2)



