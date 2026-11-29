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

SpecialUpGameInputInterfaceProcessor.jclass <- JR.newClass("SpecialUpGameInputInterfaceProcessor", function() SpecialGameInputInterfaceProcessor.jclass, function() list(),
    list(), FALSE)
SpecialUpGameInputInterfaceProcessor.jclinitDone <- FALSE
SpecialUpGameInputInterfaceProcessor.jclinit <- function() {
    if (!SpecialUpGameInputInterfaceProcessor.jclinitDone) {
        SpecialUpGameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialUpGameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialUpGameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputInterfaceProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialUpGameInputInterfaceProcessor.jfields(this)
    invisible(this)
}
SpecialUpGameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialUpGameInputInterfaceProcessor.jclass); SpecialUpGameInputInterfaceProcessor.jinit_1(this, jp1); this }

SpecialUpGameInputInterfaceProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$specialGameInputInterface, "jm_up_0")
}
JR.defineMethod(SpecialUpGameInputInterfaceProcessor.jclass, "jm_processEvent_2", SpecialUpGameInputInterfaceProcessor.jvm_processEvent_2)



