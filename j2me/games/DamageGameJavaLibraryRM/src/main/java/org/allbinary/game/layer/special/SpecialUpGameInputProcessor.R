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

SpecialUpGameInputProcessor.jclass <- JR.newClass("SpecialUpGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialUpGameInputProcessor.jclinitDone <- FALSE
SpecialUpGameInputProcessor.jclinit <- function() {
    if (!SpecialUpGameInputProcessor.jclinitDone) {
        SpecialUpGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialUpGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialUpGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialUpGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialUpGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialUpGameInputProcessor.jclass); SpecialUpGameInputProcessor.jinit_1(this, jp1); this }

SpecialUpGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_up_0")
}
JR.defineMethod(SpecialUpGameInputProcessor.jclass, "jm_processEvent_2", SpecialUpGameInputProcessor.jvm_processEvent_2)



