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

GameFeature.jclass <- JR.newClass("GameFeature", function() Feature.jclass, function() list(),
    list(), FALSE)
GameFeature.jclinitDone <- FALSE
GameFeature.jclinit <- function() {
    if (!GameFeature.jclinitDone) {
        GameFeature.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameFeature.jfields <- function(this) {
    invisible(NULL)
}

GameFeature.jinit_1 <- function(this, name) {
        Feature.jinit_1(this, name)
        GameFeature.jfields(this)
    invisible(this)
}
GameFeature.jnew_1 <- function(jp1) { this <- JR.newObject(GameFeature.jclass); GameFeature.jinit_1(this, jp1); this }



