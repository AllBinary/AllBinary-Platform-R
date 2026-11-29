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

SpecialFireGameInputProcessor.jclass <- JR.newClass("SpecialFireGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialFireGameInputProcessor.jclinitDone <- FALSE
SpecialFireGameInputProcessor.jclinit <- function() {
    if (!SpecialFireGameInputProcessor.jclinitDone) {
        SpecialFireGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialFireGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialFireGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialFireGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialFireGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialFireGameInputProcessor.jclass); SpecialFireGameInputProcessor.jinit_1(this, jp1); this }

SpecialFireGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_fire_2", allbinaryLayerManager, gameKeyEvent)
}
JR.defineMethod(SpecialFireGameInputProcessor.jclass, "jm_processEvent_2", SpecialFireGameInputProcessor.jvm_processEvent_2)



