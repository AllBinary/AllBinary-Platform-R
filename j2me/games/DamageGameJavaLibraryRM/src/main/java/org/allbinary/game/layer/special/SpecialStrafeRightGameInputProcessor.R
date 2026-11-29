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

SpecialStrafeRightGameInputProcessor.jclass <- JR.newClass("SpecialStrafeRightGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialStrafeRightGameInputProcessor.jclinitDone <- FALSE
SpecialStrafeRightGameInputProcessor.jclinit <- function() {
    if (!SpecialStrafeRightGameInputProcessor.jclinitDone) {
        SpecialStrafeRightGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialStrafeRightGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialStrafeRightGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialStrafeRightGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialStrafeRightGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialStrafeRightGameInputProcessor.jclass); SpecialStrafeRightGameInputProcessor.jinit_1(this, jp1); this }

SpecialStrafeRightGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_strafeRight_0")
}
JR.defineMethod(SpecialStrafeRightGameInputProcessor.jclass, "jm_processEvent_2", SpecialStrafeRightGameInputProcessor.jvm_processEvent_2)



