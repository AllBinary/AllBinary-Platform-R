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

Special3GameInputInterfaceProcessor.jclass <- JR.newClass("Special3GameInputInterfaceProcessor", function() SpecialGameInputInterfaceProcessor.jclass, function() list(),
    list(), FALSE)
Special3GameInputInterfaceProcessor.jclinitDone <- FALSE
Special3GameInputInterfaceProcessor.jclinit <- function() {
    if (!Special3GameInputInterfaceProcessor.jclinitDone) {
        Special3GameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Special3GameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
}

Special3GameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputInterfaceProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        Special3GameInputInterfaceProcessor.jfields(this)
    invisible(this)
}
Special3GameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(Special3GameInputInterfaceProcessor.jclass); Special3GameInputInterfaceProcessor.jinit_1(this, jp1); this }

Special3GameInputInterfaceProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$specialGameInputInterface, "jm_special3_2", allbinaryLayerManager, gameKeyEvent)
}
JR.defineMethod(Special3GameInputInterfaceProcessor.jclass, "jm_processEvent_2", Special3GameInputInterfaceProcessor.jvm_processEvent_2)



