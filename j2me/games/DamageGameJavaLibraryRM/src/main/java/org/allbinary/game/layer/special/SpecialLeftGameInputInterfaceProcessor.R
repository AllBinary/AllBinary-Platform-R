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

SpecialLeftGameInputInterfaceProcessor.jclass <- JR.newClass("SpecialLeftGameInputInterfaceProcessor", function() SpecialGameInputInterfaceProcessor.jclass, function() list(),
    list(), FALSE)
SpecialLeftGameInputInterfaceProcessor.jclinitDone <- FALSE
SpecialLeftGameInputInterfaceProcessor.jclinit <- function() {
    if (!SpecialLeftGameInputInterfaceProcessor.jclinitDone) {
        SpecialLeftGameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialLeftGameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialLeftGameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputInterfaceProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialLeftGameInputInterfaceProcessor.jfields(this)
    invisible(this)
}
SpecialLeftGameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialLeftGameInputInterfaceProcessor.jclass); SpecialLeftGameInputInterfaceProcessor.jinit_1(this, jp1); this }

SpecialLeftGameInputInterfaceProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$specialGameInputInterface, "jm_left_0")
}
JR.defineMethod(SpecialLeftGameInputInterfaceProcessor.jclass, "jm_processEvent_2", SpecialLeftGameInputInterfaceProcessor.jvm_processEvent_2)



