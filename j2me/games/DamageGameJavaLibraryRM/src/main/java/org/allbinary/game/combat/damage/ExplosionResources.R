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
# package org.allbinary.game.combat.damage

ExplosionResources.jclass <- JR.newClass("ExplosionResources", function() JObject.jclass, function() list(),
    list(EXPLOSION_90_RESOURCE = NULL, EXPLOSION_60_RESOURCE = NULL, HALF_EXPLOSION_RESOURCE = NULL, THIRD_EXPLOSION_RESOURCE = NULL), FALSE)
ExplosionResources.jcell_instance <- NULL
ExplosionResources.jclinitDone <- FALSE
ExplosionResources.jclinit <- function() {
    if (!ExplosionResources.jclinitDone) {
        ExplosionResources.jclinitDone <<- TRUE
        ExplosionResources.jcell_instance <<- ExplosionResources.jnew_0()
    }
    invisible(NULL)
}
ExplosionResources.jstatic_instance <- function() { ExplosionResources.jclinit(); ExplosionResources.jcell_instance }
ExplosionResources.jsetstatic_instance <- function(jvalue) { ExplosionResources.jclinit(); ExplosionResources.jcell_instance <<- jvalue; invisible(jvalue) }

ExplosionResources.jfields <- function(this) {
    this$EXPLOSION_90_RESOURCE <- "/explosion_sprite_90_by_90.png"
    this$EXPLOSION_60_RESOURCE <- "/explosion_sprite_60_by_60.png"
    this$HALF_EXPLOSION_RESOURCE <- "/explosion_sprite_30_by_30.png"
    this$THIRD_EXPLOSION_RESOURCE <- "/explosion_sprite_15_by_15.png"
    invisible(NULL)
}

ExplosionResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ExplosionResources.jfields(this)
    invisible(this)
}
ExplosionResources.jnew_0 <- function() { this <- JR.newObject(ExplosionResources.jclass); ExplosionResources.jinit_0(this); this }

ExplosionResources.jm_getInstance_0 <- function() {
        return(ExplosionResources.jstatic_instance())
}



