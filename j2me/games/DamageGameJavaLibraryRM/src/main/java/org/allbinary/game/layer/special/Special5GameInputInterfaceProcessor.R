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

Special5GameInputInterfaceProcessor.jclass <- JR.newClass("Special5GameInputInterfaceProcessor", function() SpecialGameInputInterfaceProcessor.jclass, function() list(),
    list(), FALSE)
Special5GameInputInterfaceProcessor.jclinitDone <- FALSE
Special5GameInputInterfaceProcessor.jclinit <- function() {
    if (!Special5GameInputInterfaceProcessor.jclinitDone) {
        Special5GameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Special5GameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
}

Special5GameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputInterfaceProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        Special5GameInputInterfaceProcessor.jfields(this)
    invisible(this)
}
Special5GameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(Special5GameInputInterfaceProcessor.jclass); Special5GameInputInterfaceProcessor.jinit_1(this, jp1); this }

Special5GameInputInterfaceProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$specialGameInputInterface, "jm_special5_2", allbinaryLayerManager, gameKeyEvent)
}
JR.defineMethod(Special5GameInputInterfaceProcessor.jclass, "jm_processEvent_2", Special5GameInputInterfaceProcessor.jvm_processEvent_2)



