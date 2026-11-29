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

SpecialStrafeLeftGameInputProcessor.jclass <- JR.newClass("SpecialStrafeLeftGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialStrafeLeftGameInputProcessor.jclinitDone <- FALSE
SpecialStrafeLeftGameInputProcessor.jclinit <- function() {
    if (!SpecialStrafeLeftGameInputProcessor.jclinitDone) {
        SpecialStrafeLeftGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialStrafeLeftGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialStrafeLeftGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialStrafeLeftGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialStrafeLeftGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialStrafeLeftGameInputProcessor.jclass); SpecialStrafeLeftGameInputProcessor.jinit_1(this, jp1); this }

SpecialStrafeLeftGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_strafeLeft_0")
}
JR.defineMethod(SpecialStrafeLeftGameInputProcessor.jclass, "jm_processEvent_2", SpecialStrafeLeftGameInputProcessor.jvm_processEvent_2)



