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
# package org.allbinary.game.configuration.feature

TouchFeatureFactory.jclass <- JR.newClass("TouchFeatureFactory", function() JObject.jclass, function() list(),
    list(TOUCH_ENABLED = NULL, SHOW_SCREEN_BUTTONS = NULL, AUTO_HIDE_SHOW_SCREEN_BUTTONS = NULL, HIDE_SCREEN_BUTTONS = NULL), FALSE)
TouchFeatureFactory.jcell_instance <- NULL
TouchFeatureFactory.jclinitDone <- FALSE
TouchFeatureFactory.jclinit <- function() {
    if (!TouchFeatureFactory.jclinitDone) {
        TouchFeatureFactory.jclinitDone <<- TRUE
        TouchFeatureFactory.jcell_instance <<- TouchFeatureFactory.jnew_0()
    }
    invisible(NULL)
}
TouchFeatureFactory.jstatic_instance <- function() { TouchFeatureFactory.jclinit(); TouchFeatureFactory.jcell_instance }
TouchFeatureFactory.jsetstatic_instance <- function(jvalue) { TouchFeatureFactory.jclinit(); TouchFeatureFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TouchFeatureFactory.jfields <- function(this) {
    this$TOUCH_ENABLED <- TouchFeature.jnew_1("Touch Enabled")
    this$SHOW_SCREEN_BUTTONS <- TouchFeature.jnew_1("Show")
    this$AUTO_HIDE_SHOW_SCREEN_BUTTONS <- TouchFeature.jnew_1("Auto Hide (One Level)")
    this$HIDE_SCREEN_BUTTONS <- TouchFeature.jnew_1("Hide")
    invisible(NULL)
}

TouchFeatureFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchFeatureFactory.jfields(this)
    invisible(this)
}
TouchFeatureFactory.jnew_0 <- function() { this <- JR.newObject(TouchFeatureFactory.jclass); TouchFeatureFactory.jinit_0(this); this }

TouchFeatureFactory.jm_getInstance_0 <- function() {
        return(TouchFeatureFactory.jstatic_instance())
}



