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

GraphicsFeature.jclass <- JR.newClass("GraphicsFeature", function() Feature.jclass, function() list(),
    list(), FALSE)
GraphicsFeature.jclinitDone <- FALSE
GraphicsFeature.jclinit <- function() {
    if (!GraphicsFeature.jclinitDone) {
        GraphicsFeature.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

GraphicsFeature.jfields <- function(this) {
    invisible(NULL)
}

GraphicsFeature.jinit_1 <- function(this, name) {
        Feature.jinit_1(this, name)
        GraphicsFeature.jfields(this)
    invisible(this)
}
GraphicsFeature.jnew_1 <- function(jp1) { this <- JR.newObject(GraphicsFeature.jclass); GraphicsFeature.jinit_1(this, jp1); this }



