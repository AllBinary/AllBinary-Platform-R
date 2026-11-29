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
# package org.allbinary.game.midlet

DemoGameMidletStateFactory.jclass <- JR.newClass("DemoGameMidletStateFactory", function() JObject.jclass, function() list(),
    list(NONE = NULL, START_DEMO = NULL, START_GAME = NULL, START_INPUT_MAPPING = NULL), FALSE)
DemoGameMidletStateFactory.jcell_STATE <- NULL
DemoGameMidletStateFactory.jclinitDone <- FALSE
DemoGameMidletStateFactory.jclinit <- function() {
    if (!DemoGameMidletStateFactory.jclinitDone) {
        DemoGameMidletStateFactory.jclinitDone <<- TRUE
        DemoGameMidletStateFactory.jcell_STATE <<- DemoGameMidletStateFactory.jnew_0()
    }
    invisible(NULL)
}
DemoGameMidletStateFactory.jstatic_STATE <- function() { DemoGameMidletStateFactory.jclinit(); DemoGameMidletStateFactory.jcell_STATE }
DemoGameMidletStateFactory.jsetstatic_STATE <- function(jvalue) { DemoGameMidletStateFactory.jclinit(); DemoGameMidletStateFactory.jcell_STATE <<- jvalue; invisible(jvalue) }

DemoGameMidletStateFactory.jfields <- function(this) {
    this$NONE <- DemoGameMidletState.jnew_0()
    this$START_DEMO <- DemoGameMidletState.jnew_0()
    this$START_GAME <- DemoGameMidletState.jnew_0()
    this$START_INPUT_MAPPING <- DemoGameMidletState.jnew_0()
    invisible(NULL)
}

DemoGameMidletStateFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    DemoGameMidletStateFactory.jfields(this)
    invisible(this)
}
DemoGameMidletStateFactory.jnew_0 <- function() { this <- JR.newObject(DemoGameMidletStateFactory.jclass); DemoGameMidletStateFactory.jinit_0(this); this }

DemoGameMidletStateFactory.jm_getInstance_0 <- function() {
        return(DemoGameMidletStateFactory.jstatic_STATE())
}



