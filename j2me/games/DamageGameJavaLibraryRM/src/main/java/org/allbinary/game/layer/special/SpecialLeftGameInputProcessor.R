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

SpecialLeftGameInputProcessor.jclass <- JR.newClass("SpecialLeftGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialLeftGameInputProcessor.jclinitDone <- FALSE
SpecialLeftGameInputProcessor.jclinit <- function() {
    if (!SpecialLeftGameInputProcessor.jclinitDone) {
        SpecialLeftGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialLeftGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialLeftGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialLeftGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialLeftGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialLeftGameInputProcessor.jclass); SpecialLeftGameInputProcessor.jinit_1(this, jp1); this }

SpecialLeftGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_left_0")
}
JR.defineMethod(SpecialLeftGameInputProcessor.jclass, "jm_processEvent_2", SpecialLeftGameInputProcessor.jvm_processEvent_2)



