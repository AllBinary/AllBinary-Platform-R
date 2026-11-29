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
# package org.allbinary.game.graphics.hud

BasicHudFactory.jclass <- JR.newClass("BasicHudFactory", function() JObject.jclass, function() list(),
    list(DIRECTION_EXCEPTION = NULL, VERTICAL = 0, HORIZONTAL = 0, BOTTOMLEFT = 0, BOTTOMRIGHT = 0, TOPLEFT = 0, TOPRIGHT = 0, BOTTOMCENTER = 0, TOPCENTER = 0, ABSOLUTE = 0), FALSE)
BasicHudFactory.jcell_instance <- NULL
BasicHudFactory.jclinitDone <- FALSE
BasicHudFactory.jclinit <- function() {
    if (!BasicHudFactory.jclinitDone) {
        BasicHudFactory.jclinitDone <<- TRUE
        BasicHudFactory.jcell_instance <<- BasicHudFactory.jnew_0()
    }
    invisible(NULL)
}
BasicHudFactory.jstatic_instance <- function() { BasicHudFactory.jclinit(); BasicHudFactory.jcell_instance }
BasicHudFactory.jsetstatic_instance <- function(jvalue) { BasicHudFactory.jclinit(); BasicHudFactory.jcell_instance <<- jvalue; invisible(jvalue) }

BasicHudFactory.jfields <- function(this) {
    this$DIRECTION_EXCEPTION <- "Only Horizontal Direction is Allowed Currently"
    this$VERTICAL <- 0
    this$HORIZONTAL <- 1
    this$BOTTOMLEFT <- 0
    this$BOTTOMRIGHT <- 1
    this$TOPLEFT <- 2
    this$TOPRIGHT <- 3
    this$BOTTOMCENTER <- 4
    this$TOPCENTER <- 5
    this$ABSOLUTE <- 6
    invisible(NULL)
}

BasicHudFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicHudFactory.jfields(this)
    invisible(this)
}
BasicHudFactory.jnew_0 <- function() { this <- JR.newObject(BasicHudFactory.jclass); BasicHudFactory.jinit_0(this); this }

BasicHudFactory.jm_getInstance_0 <- function() {
        return(BasicHudFactory.jstatic_instance())
}



