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
# package org.allbinary.game.ag.layer.weapon.mine

MineLayerFactory.jclass <- JR.newClass("MineLayerFactory", function() JObject.jclass, function() list(AllBinaryLayerFactoryInterface.jclass),
    list(viewPositionFactoryInterface = NULL), FALSE)
MineLayerFactory.jclinitDone <- FALSE
MineLayerFactory.jclinit <- function() {
    if (!MineLayerFactory.jclinitDone) {
        MineLayerFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

MineLayerFactory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

MineLayerFactory.jinit_1 <- function(this, viewPositionFactoryInterface) {
    JObject.jinit_0(this)
    MineLayerFactory.jfields(this)
        this$viewPositionFactoryInterface <- viewPositionFactoryInterface
    invisible(this)
}
MineLayerFactory.jnew_1 <- function(jp1) { this <- JR.newObject(MineLayerFactory.jclass); MineLayerFactory.jinit_1(this, jp1); this }

MineLayerFactory.jvm_getInstance_0 <- function(this) {
        return(MineLayer.jnew_1(JR.send(this$viewPositionFactoryInterface, "jm_getInstance_0")))
}
JR.defineMethod(MineLayerFactory.jclass, "jm_getInstance_0", MineLayerFactory.jvm_getInstance_0)



