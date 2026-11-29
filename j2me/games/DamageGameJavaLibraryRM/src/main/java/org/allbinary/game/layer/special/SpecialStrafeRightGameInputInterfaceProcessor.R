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

SpecialStrafeRightGameInputInterfaceProcessor.jclass <- JR.newClass("SpecialStrafeRightGameInputInterfaceProcessor", function() SpecialGameInputInterfaceProcessor.jclass, function() list(),
    list(), FALSE)
SpecialStrafeRightGameInputInterfaceProcessor.jclinitDone <- FALSE
SpecialStrafeRightGameInputInterfaceProcessor.jclinit <- function() {
    if (!SpecialStrafeRightGameInputInterfaceProcessor.jclinitDone) {
        SpecialStrafeRightGameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialStrafeRightGameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialStrafeRightGameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputInterfaceProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialStrafeRightGameInputInterfaceProcessor.jfields(this)
    invisible(this)
}
SpecialStrafeRightGameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialStrafeRightGameInputInterfaceProcessor.jclass); SpecialStrafeRightGameInputInterfaceProcessor.jinit_1(this, jp1); this }

SpecialStrafeRightGameInputInterfaceProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$specialGameInputInterface, "jm_strafeRight_0")
}
JR.defineMethod(SpecialStrafeRightGameInputInterfaceProcessor.jclass, "jm_processEvent_2", SpecialStrafeRightGameInputInterfaceProcessor.jvm_processEvent_2)



