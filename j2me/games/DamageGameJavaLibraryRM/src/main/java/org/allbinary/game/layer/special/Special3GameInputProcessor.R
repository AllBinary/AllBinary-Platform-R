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

Special3GameInputProcessor.jclass <- JR.newClass("Special3GameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
Special3GameInputProcessor.jclinitDone <- FALSE
Special3GameInputProcessor.jclinit <- function() {
    if (!Special3GameInputProcessor.jclinitDone) {
        Special3GameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Special3GameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

Special3GameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        Special3GameInputProcessor.jfields(this)
    invisible(this)
}
Special3GameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(Special3GameInputProcessor.jclass); Special3GameInputProcessor.jinit_1(this, jp1); this }

Special3GameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_special3_2", allbinaryLayerManager, gameKeyEvent)
}
JR.defineMethod(Special3GameInputProcessor.jclass, "jm_processEvent_2", Special3GameInputProcessor.jvm_processEvent_2)



