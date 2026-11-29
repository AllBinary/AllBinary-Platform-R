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

Special4GameInputInterfaceProcessor.jclass <- JR.newClass("Special4GameInputInterfaceProcessor", function() SpecialGameInputInterfaceProcessor.jclass, function() list(),
    list(), FALSE)
Special4GameInputInterfaceProcessor.jclinitDone <- FALSE
Special4GameInputInterfaceProcessor.jclinit <- function() {
    if (!Special4GameInputInterfaceProcessor.jclinitDone) {
        Special4GameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Special4GameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
}

Special4GameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputInterfaceProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        Special4GameInputInterfaceProcessor.jfields(this)
    invisible(this)
}
Special4GameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(Special4GameInputInterfaceProcessor.jclass); Special4GameInputInterfaceProcessor.jinit_1(this, jp1); this }

Special4GameInputInterfaceProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$specialGameInputInterface, "jm_special4_2", allbinaryLayerManager, gameKeyEvent)
}
JR.defineMethod(Special4GameInputInterfaceProcessor.jclass, "jm_processEvent_2", Special4GameInputInterfaceProcessor.jvm_processEvent_2)



