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

Special5GameInputProcessor.jclass <- JR.newClass("Special5GameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
Special5GameInputProcessor.jclinitDone <- FALSE
Special5GameInputProcessor.jclinit <- function() {
    if (!Special5GameInputProcessor.jclinitDone) {
        Special5GameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Special5GameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

Special5GameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        Special5GameInputProcessor.jfields(this)
    invisible(this)
}
Special5GameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(Special5GameInputProcessor.jclass); Special5GameInputProcessor.jinit_1(this, jp1); this }

Special5GameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_special5_2", allbinaryLayerManager, gameKeyEvent)
}
JR.defineMethod(Special5GameInputProcessor.jclass, "jm_processEvent_2", Special5GameInputProcessor.jvm_processEvent_2)



