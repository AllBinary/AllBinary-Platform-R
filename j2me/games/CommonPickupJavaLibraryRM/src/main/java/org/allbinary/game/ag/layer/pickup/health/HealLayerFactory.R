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
# package org.allbinary.game.ag.layer.pickup.health

HealLayerFactory.jclass <- JR.newClass("HealLayerFactory", function() JObject.jclass, function() list(AllBinaryLayerFactoryInterface.jclass),
    list(), FALSE)
HealLayerFactory.jclinitDone <- FALSE
HealLayerFactory.jclinit <- function() {
    if (!HealLayerFactory.jclinitDone) {
        HealLayerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

HealLayerFactory.jfields <- function(this) {
    invisible(NULL)
}
HealLayerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    HealLayerFactory.jfields(this)
    invisible(this)
}
HealLayerFactory.jnew_0 <- function() { this <- JR.newObject(HealLayerFactory.jclass); HealLayerFactory.jinit_0(this); this }

HealLayerFactory.jvm_getInstance_0 <- function(this) {
        return(HealLayer.jnew_0())
}
JR.defineMethod(HealLayerFactory.jclass, "jm_getInstance_0", HealLayerFactory.jvm_getInstance_0)



