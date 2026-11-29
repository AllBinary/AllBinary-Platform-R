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

Special1GameInputInterfaceProcessor.jclass <- JR.newClass("Special1GameInputInterfaceProcessor", function() SpecialGameInputInterfaceProcessor.jclass, function() list(),
    list(), FALSE)
Special1GameInputInterfaceProcessor.jclinitDone <- FALSE
Special1GameInputInterfaceProcessor.jclinit <- function() {
    if (!Special1GameInputInterfaceProcessor.jclinitDone) {
        Special1GameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Special1GameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
}

Special1GameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputInterfaceProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        Special1GameInputInterfaceProcessor.jfields(this)
    invisible(this)
}
Special1GameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(Special1GameInputInterfaceProcessor.jclass); Special1GameInputInterfaceProcessor.jinit_1(this, jp1); this }

Special1GameInputInterfaceProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$specialGameInputInterface, "jm_special1_2", allbinaryLayerManager, gameKeyEvent)
}
JR.defineMethod(Special1GameInputInterfaceProcessor.jclass, "jm_processEvent_2", Special1GameInputInterfaceProcessor.jvm_processEvent_2)



