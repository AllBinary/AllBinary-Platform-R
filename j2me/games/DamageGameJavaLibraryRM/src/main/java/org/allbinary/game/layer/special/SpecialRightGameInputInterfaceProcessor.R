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

SpecialRightGameInputInterfaceProcessor.jclass <- JR.newClass("SpecialRightGameInputInterfaceProcessor", function() SpecialGameInputInterfaceProcessor.jclass, function() list(),
    list(), FALSE)
SpecialRightGameInputInterfaceProcessor.jclinitDone <- FALSE
SpecialRightGameInputInterfaceProcessor.jclinit <- function() {
    if (!SpecialRightGameInputInterfaceProcessor.jclinitDone) {
        SpecialRightGameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialRightGameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialRightGameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputInterfaceProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialRightGameInputInterfaceProcessor.jfields(this)
    invisible(this)
}
SpecialRightGameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialRightGameInputInterfaceProcessor.jclass); SpecialRightGameInputInterfaceProcessor.jinit_1(this, jp1); this }

SpecialRightGameInputInterfaceProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$specialGameInputInterface, "jm_right_0")
}
JR.defineMethod(SpecialRightGameInputInterfaceProcessor.jclass, "jm_processEvent_2", SpecialRightGameInputInterfaceProcessor.jvm_processEvent_2)



