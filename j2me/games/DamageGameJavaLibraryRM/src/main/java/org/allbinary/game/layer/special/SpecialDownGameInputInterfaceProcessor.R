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

SpecialDownGameInputInterfaceProcessor.jclass <- JR.newClass("SpecialDownGameInputInterfaceProcessor", function() SpecialGameInputInterfaceProcessor.jclass, function() list(),
    list(), FALSE)
SpecialDownGameInputInterfaceProcessor.jclinitDone <- FALSE
SpecialDownGameInputInterfaceProcessor.jclinit <- function() {
    if (!SpecialDownGameInputInterfaceProcessor.jclinitDone) {
        SpecialDownGameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialDownGameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialDownGameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputInterfaceProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialDownGameInputInterfaceProcessor.jfields(this)
    invisible(this)
}
SpecialDownGameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialDownGameInputInterfaceProcessor.jclass); SpecialDownGameInputInterfaceProcessor.jinit_1(this, jp1); this }

SpecialDownGameInputInterfaceProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$specialGameInputInterface, "jm_down_0")
}
JR.defineMethod(SpecialDownGameInputInterfaceProcessor.jclass, "jm_processEvent_2", SpecialDownGameInputInterfaceProcessor.jvm_processEvent_2)



