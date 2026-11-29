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
# package org.allbinary.time

GameTickTimeDelayHelperFactory.jclass <- JR.newClass("GameTickTimeDelayHelperFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
GameTickTimeDelayHelperFactory.jcell_instance <- NULL
GameTickTimeDelayHelperFactory.jclinitDone <- FALSE
GameTickTimeDelayHelperFactory.jclinit <- function() {
    if (!GameTickTimeDelayHelperFactory.jclinitDone) {
        GameTickTimeDelayHelperFactory.jclinitDone <<- TRUE
        GameTickTimeDelayHelperFactory.jcell_instance <<- GameTickTimeDelayHelper.jnew_1(JR.i32(-1))
    }
    invisible(NULL)
}
GameTickTimeDelayHelperFactory.jstatic_instance <- function() { GameTickTimeDelayHelperFactory.jclinit(); GameTickTimeDelayHelperFactory.jcell_instance }
GameTickTimeDelayHelperFactory.jsetstatic_instance <- function(jvalue) { GameTickTimeDelayHelperFactory.jclinit(); GameTickTimeDelayHelperFactory.jcell_instance <<- jvalue; invisible(jvalue) }

GameTickTimeDelayHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

GameTickTimeDelayHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    GameTickTimeDelayHelperFactory.jfields(this)
    invisible(this)
}
GameTickTimeDelayHelperFactory.jnew_0 <- function() { this <- JR.newObject(GameTickTimeDelayHelperFactory.jclass); GameTickTimeDelayHelperFactory.jinit_0(this); this }

GameTickTimeDelayHelperFactory.jm_getInstance_0 <- function() {
        return(GameTickTimeDelayHelperFactory.jstatic_instance())
}



