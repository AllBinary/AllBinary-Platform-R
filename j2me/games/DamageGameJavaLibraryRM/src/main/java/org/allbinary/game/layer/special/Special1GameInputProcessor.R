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

Special1GameInputProcessor.jclass <- JR.newClass("Special1GameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
Special1GameInputProcessor.jclinitDone <- FALSE
Special1GameInputProcessor.jclinit <- function() {
    if (!Special1GameInputProcessor.jclinitDone) {
        Special1GameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Special1GameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

Special1GameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        Special1GameInputProcessor.jfields(this)
    invisible(this)
}
Special1GameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(Special1GameInputProcessor.jclass); Special1GameInputProcessor.jinit_1(this, jp1); this }

Special1GameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_special1_2", allbinaryLayerManager, gameKeyEvent)
}
JR.defineMethod(Special1GameInputProcessor.jclass, "jm_processEvent_2", Special1GameInputProcessor.jvm_processEvent_2)



