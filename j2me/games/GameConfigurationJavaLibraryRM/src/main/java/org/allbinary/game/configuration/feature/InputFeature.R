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

InputFeature.jclass <- JR.newClass("InputFeature", function() Feature.jclass, function() list(),
    list(), FALSE)
InputFeature.jclinitDone <- FALSE
InputFeature.jclinit <- function() {
    if (!InputFeature.jclinitDone) {
        InputFeature.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputFeature.jfields <- function(this) {
    invisible(NULL)
}

InputFeature.jinit_1 <- function(this, name) {
        Feature.jinit_1(this, name)
        InputFeature.jfields(this)
    invisible(this)
}
InputFeature.jnew_1 <- function(jp1) { this <- JR.newObject(InputFeature.jclass); InputFeature.jinit_1(this, jp1); this }



