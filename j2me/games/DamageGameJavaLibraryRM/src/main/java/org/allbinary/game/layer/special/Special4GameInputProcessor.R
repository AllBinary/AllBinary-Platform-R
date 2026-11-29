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

Special4GameInputProcessor.jclass <- JR.newClass("Special4GameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
Special4GameInputProcessor.jclinitDone <- FALSE
Special4GameInputProcessor.jclinit <- function() {
    if (!Special4GameInputProcessor.jclinitDone) {
        Special4GameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Special4GameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

Special4GameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        Special4GameInputProcessor.jfields(this)
    invisible(this)
}
Special4GameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(Special4GameInputProcessor.jclass); Special4GameInputProcessor.jinit_1(this, jp1); this }

Special4GameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_special4_2", allbinaryLayerManager, gameKeyEvent)
}
JR.defineMethod(Special4GameInputProcessor.jclass, "jm_processEvent_2", Special4GameInputProcessor.jvm_processEvent_2)



