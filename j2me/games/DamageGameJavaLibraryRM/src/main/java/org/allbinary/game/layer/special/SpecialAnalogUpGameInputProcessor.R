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

SpecialAnalogUpGameInputProcessor.jclass <- JR.newClass("SpecialAnalogUpGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialAnalogUpGameInputProcessor.jclinitDone <- FALSE
SpecialAnalogUpGameInputProcessor.jclinit <- function() {
    if (!SpecialAnalogUpGameInputProcessor.jclinitDone) {
        SpecialAnalogUpGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialAnalogUpGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialAnalogUpGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialAnalogUpGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialAnalogUpGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialAnalogUpGameInputProcessor.jclass); SpecialAnalogUpGameInputProcessor.jinit_1(this, jp1); this }

SpecialAnalogUpGameInputProcessor.jvm_processAnalog_3 <- function(this, allbinaryLayerManager, gameKeyEvent, yAnalogValue) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_upAnalog_1", yAnalogValue)
}
JR.defineMethod(SpecialAnalogUpGameInputProcessor.jclass, "jm_processAnalog_3", SpecialAnalogUpGameInputProcessor.jvm_processAnalog_3)



