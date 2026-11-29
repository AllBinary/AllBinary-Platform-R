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

Special2GameInputProcessor.jclass <- JR.newClass("Special2GameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
Special2GameInputProcessor.jclinitDone <- FALSE
Special2GameInputProcessor.jclinit <- function() {
    if (!Special2GameInputProcessor.jclinitDone) {
        Special2GameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Special2GameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

Special2GameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        Special2GameInputProcessor.jfields(this)
    invisible(this)
}
Special2GameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(Special2GameInputProcessor.jclass); Special2GameInputProcessor.jinit_1(this, jp1); this }

Special2GameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_special2_2", allbinaryLayerManager, gameKeyEvent)
}
JR.defineMethod(Special2GameInputProcessor.jclass, "jm_processEvent_2", Special2GameInputProcessor.jvm_processEvent_2)



