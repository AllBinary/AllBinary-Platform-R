# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.input.form

PlayersSingletonFactory.jclass <- JR.newClass("PlayersSingletonFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
PlayersSingletonFactory.jcell_total <- 0
PlayersSingletonFactory.jclinitDone <- FALSE
PlayersSingletonFactory.jclinit <- function() {
    if (!PlayersSingletonFactory.jclinitDone) {
        PlayersSingletonFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
PlayersSingletonFactory.jstatic_total <- function() { PlayersSingletonFactory.jclinit(); PlayersSingletonFactory.jcell_total }
PlayersSingletonFactory.jsetstatic_total <- function(jvalue) { PlayersSingletonFactory.jclinit(); PlayersSingletonFactory.jcell_total <<- jvalue; invisible(jvalue) }

PlayersSingletonFactory.jfields <- function(this) {
    invisible(NULL)
}
PlayersSingletonFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlayersSingletonFactory.jfields(this)
    invisible(this)
}
PlayersSingletonFactory.jnew_0 <- function() { this <- JR.newObject(PlayersSingletonFactory.jclass); PlayersSingletonFactory.jinit_0(this); this }



