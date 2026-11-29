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

Special2GameInputInterfaceProcessor.jclass <- JR.newClass("Special2GameInputInterfaceProcessor", function() SpecialGameInputInterfaceProcessor.jclass, function() list(),
    list(), FALSE)
Special2GameInputInterfaceProcessor.jclinitDone <- FALSE
Special2GameInputInterfaceProcessor.jclinit <- function() {
    if (!Special2GameInputInterfaceProcessor.jclinitDone) {
        Special2GameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Special2GameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
}

Special2GameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputInterfaceProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        Special2GameInputInterfaceProcessor.jfields(this)
    invisible(this)
}
Special2GameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(Special2GameInputInterfaceProcessor.jclass); Special2GameInputInterfaceProcessor.jinit_1(this, jp1); this }

Special2GameInputInterfaceProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$specialGameInputInterface, "jm_special2_2", allbinaryLayerManager, gameKeyEvent)
}
JR.defineMethod(Special2GameInputInterfaceProcessor.jclass, "jm_processEvent_2", Special2GameInputInterfaceProcessor.jvm_processEvent_2)



