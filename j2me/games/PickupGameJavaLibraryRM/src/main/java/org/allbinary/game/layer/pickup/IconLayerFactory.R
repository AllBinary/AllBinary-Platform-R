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
# package org.allbinary.game.layer.pickup

IconLayerFactory.jclass <- JR.newClass("IconLayerFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
IconLayerFactory.jclinitDone <- FALSE
IconLayerFactory.jclinit <- function() {
    if (!IconLayerFactory.jclinitDone) {
        IconLayerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

IconLayerFactory.jfields <- function(this) {
    invisible(NULL)
}
IconLayerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    IconLayerFactory.jfields(this)
    invisible(this)
}
IconLayerFactory.jnew_0 <- function() { this <- JR.newObject(IconLayerFactory.jclass); IconLayerFactory.jinit_0(this); this }

IconLayerFactory.jm_getInstance_3 <- function(animationInterface, width, height) {
        return(IconLayer.jnew_3(animationInterface, width, height))
}



