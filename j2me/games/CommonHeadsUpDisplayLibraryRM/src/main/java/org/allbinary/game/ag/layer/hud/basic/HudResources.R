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
# package org.allbinary.game.ag.layer.hud.basic

HudResources.jclass <- JR.newClass("HudResources", function() JObject.jclass, function() list(),
    list(RESOURCE_LIFE = NULL, RESOURCE_HEALTH = NULL), FALSE)
HudResources.jcell_instance <- NULL
HudResources.jclinitDone <- FALSE
HudResources.jclinit <- function() {
    if (!HudResources.jclinitDone) {
        HudResources.jclinitDone <<- TRUE
        HudResources.jcell_instance <<- HudResources.jnew_0()
    }
    invisible(NULL)
}
HudResources.jstatic_instance <- function() { HudResources.jclinit(); HudResources.jcell_instance }
HudResources.jsetstatic_instance <- function(jvalue) { HudResources.jclinit(); HudResources.jcell_instance <<- jvalue; invisible(jvalue) }

HudResources.jfields <- function(this) {
    this$RESOURCE_LIFE <- "/hud_life_10_by_10.png"
    this$RESOURCE_HEALTH <- "/hud_health_10_by_10.png"
    invisible(NULL)
}

HudResources.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HudResources.jfields(this)
    invisible(this)
}
HudResources.jnew_0 <- function() { this <- JR.newObject(HudResources.jclass); HudResources.jinit_0(this); this }

HudResources.jm_getInstance_0 <- function() {
        return(HudResources.jstatic_instance())
}



