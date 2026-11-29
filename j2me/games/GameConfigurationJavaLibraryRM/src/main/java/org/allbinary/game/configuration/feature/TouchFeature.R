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

TouchFeature.jclass <- JR.newClass("TouchFeature", function() Feature.jclass, function() list(),
    list(), FALSE)
TouchFeature.jclinitDone <- FALSE
TouchFeature.jclinit <- function() {
    if (!TouchFeature.jclinitDone) {
        TouchFeature.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchFeature.jfields <- function(this) {
    invisible(NULL)
}

TouchFeature.jinit_1 <- function(this, name) {
        Feature.jinit_1(this, name)
        TouchFeature.jfields(this)
    invisible(this)
}
TouchFeature.jnew_1 <- function(jp1) { this <- JR.newObject(TouchFeature.jclass); TouchFeature.jinit_1(this, jp1); this }



