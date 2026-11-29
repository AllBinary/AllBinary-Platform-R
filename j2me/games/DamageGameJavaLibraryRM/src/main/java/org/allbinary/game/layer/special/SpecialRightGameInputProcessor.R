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

SpecialRightGameInputProcessor.jclass <- JR.newClass("SpecialRightGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialRightGameInputProcessor.jclinitDone <- FALSE
SpecialRightGameInputProcessor.jclinit <- function() {
    if (!SpecialRightGameInputProcessor.jclinitDone) {
        SpecialRightGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialRightGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialRightGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialRightGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialRightGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialRightGameInputProcessor.jclass); SpecialRightGameInputProcessor.jinit_1(this, jp1); this }

SpecialRightGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_right_0")
}
JR.defineMethod(SpecialRightGameInputProcessor.jclass, "jm_processEvent_2", SpecialRightGameInputProcessor.jvm_processEvent_2)



