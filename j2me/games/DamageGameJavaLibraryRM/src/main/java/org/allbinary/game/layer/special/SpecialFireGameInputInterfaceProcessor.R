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
# package org.allbinary.game.layer.special

SpecialFireGameInputInterfaceProcessor.jclass <- JR.newClass("SpecialFireGameInputInterfaceProcessor", function() SpecialGameInputInterfaceProcessor.jclass, function() list(),
    list(), FALSE)
SpecialFireGameInputInterfaceProcessor.jclinitDone <- FALSE
SpecialFireGameInputInterfaceProcessor.jclinit <- function() {
    if (!SpecialFireGameInputInterfaceProcessor.jclinitDone) {
        SpecialFireGameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialFireGameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialFireGameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputInterfaceProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialFireGameInputInterfaceProcessor.jfields(this)
    invisible(this)
}
SpecialFireGameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialFireGameInputInterfaceProcessor.jclass); SpecialFireGameInputInterfaceProcessor.jinit_1(this, jp1); this }

SpecialFireGameInputInterfaceProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$specialGameInputInterface, "jm_fire_2", allbinaryLayerManager, gameKeyEvent)
}
JR.defineMethod(SpecialFireGameInputInterfaceProcessor.jclass, "jm_processEvent_2", SpecialFireGameInputInterfaceProcessor.jvm_processEvent_2)



