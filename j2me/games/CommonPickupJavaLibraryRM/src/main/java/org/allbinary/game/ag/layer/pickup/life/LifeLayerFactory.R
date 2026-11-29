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
# package org.allbinary.game.ag.layer.pickup.life

LifeLayerFactory.jclass <- JR.newClass("LifeLayerFactory", function() JObject.jclass, function() list(AllBinaryLayerFactoryInterface.jclass),
    list(), FALSE)
LifeLayerFactory.jclinitDone <- FALSE
LifeLayerFactory.jclinit <- function() {
    if (!LifeLayerFactory.jclinitDone) {
        LifeLayerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LifeLayerFactory.jfields <- function(this) {
    invisible(NULL)
}
LifeLayerFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LifeLayerFactory.jfields(this)
    invisible(this)
}
LifeLayerFactory.jnew_0 <- function() { this <- JR.newObject(LifeLayerFactory.jclass); LifeLayerFactory.jinit_0(this); this }

LifeLayerFactory.jvm_getInstance_0 <- function(this) {
        return(LifeLayer.jnew_0())
}
JR.defineMethod(LifeLayerFactory.jclass, "jm_getInstance_0", LifeLayerFactory.jvm_getInstance_0)



