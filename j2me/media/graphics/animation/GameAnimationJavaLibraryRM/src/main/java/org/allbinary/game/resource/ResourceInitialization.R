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
# package org.allbinary.game.resource

ResourceInitialization.jclass <- JR.newClass("ResourceInitialization", function() Init.jclass, function() list(),
    list(), FALSE)
ResourceInitialization.jclinitDone <- FALSE
ResourceInitialization.jclinit <- function() {
    if (!ResourceInitialization.jclinitDone) {
        ResourceInitialization.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ResourceInitialization.jfields <- function(this) {
    invisible(NULL)
}
ResourceInitialization.jinit_0 <- function(this) {
    Init.jinit_0(this)
    ResourceInitialization.jfields(this)
    invisible(this)
}
ResourceInitialization.jnew_0 <- function() { this <- JR.newObject(ResourceInitialization.jclass); ResourceInitialization.jinit_0(this); this }



