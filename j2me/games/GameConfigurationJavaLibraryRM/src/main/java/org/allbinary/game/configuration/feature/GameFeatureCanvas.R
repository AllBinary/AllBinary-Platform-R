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

GameFeatureCanvas.jclass <- JR.newClass("GameFeatureCanvas", function() Canvas.jclass, function() list(),
    list(), FALSE)
GameFeatureCanvas.jclinitDone <- FALSE
GameFeatureCanvas.jclinit <- function() {
    if (!GameFeatureCanvas.jclinitDone) {
        GameFeatureCanvas.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GameFeatureCanvas.jfields <- function(this) {
    invisible(NULL)
}

GameFeatureCanvas.jinit_0 <- function(this) {
    Canvas.jinit_0(this)
    GameFeatureCanvas.jfields(this)
    invisible(this)
}
GameFeatureCanvas.jnew_0 <- function() { this <- JR.newObject(GameFeatureCanvas.jclass); GameFeatureCanvas.jinit_0(this); this }

GameFeatureCanvas.jvm_paint_1 <- function(this, graphics) {
}
JR.defineMethod(GameFeatureCanvas.jclass, "jm_paint_1", GameFeatureCanvas.jvm_paint_1)



