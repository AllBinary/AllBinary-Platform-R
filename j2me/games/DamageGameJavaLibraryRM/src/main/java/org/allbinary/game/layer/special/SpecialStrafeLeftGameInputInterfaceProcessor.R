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

SpecialStrafeLeftGameInputInterfaceProcessor.jclass <- JR.newClass("SpecialStrafeLeftGameInputInterfaceProcessor", function() SpecialGameInputInterfaceProcessor.jclass, function() list(),
    list(), FALSE)
SpecialStrafeLeftGameInputInterfaceProcessor.jclinitDone <- FALSE
SpecialStrafeLeftGameInputInterfaceProcessor.jclinit <- function() {
    if (!SpecialStrafeLeftGameInputInterfaceProcessor.jclinitDone) {
        SpecialStrafeLeftGameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialStrafeLeftGameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialStrafeLeftGameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputInterfaceProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialStrafeLeftGameInputInterfaceProcessor.jfields(this)
    invisible(this)
}
SpecialStrafeLeftGameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialStrafeLeftGameInputInterfaceProcessor.jclass); SpecialStrafeLeftGameInputInterfaceProcessor.jinit_1(this, jp1); this }

SpecialStrafeLeftGameInputInterfaceProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$specialGameInputInterface, "jm_strafeLeft_0")
}
JR.defineMethod(SpecialStrafeLeftGameInputInterfaceProcessor.jclass, "jm_processEvent_2", SpecialStrafeLeftGameInputInterfaceProcessor.jvm_processEvent_2)



