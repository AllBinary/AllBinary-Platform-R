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

SpecialAnalogLeftGameInputProcessor.jclass <- JR.newClass("SpecialAnalogLeftGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialAnalogLeftGameInputProcessor.jclinitDone <- FALSE
SpecialAnalogLeftGameInputProcessor.jclinit <- function() {
    if (!SpecialAnalogLeftGameInputProcessor.jclinitDone) {
        SpecialAnalogLeftGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialAnalogLeftGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialAnalogLeftGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialAnalogLeftGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialAnalogLeftGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialAnalogLeftGameInputProcessor.jclass); SpecialAnalogLeftGameInputProcessor.jinit_1(this, jp1); this }

SpecialAnalogLeftGameInputProcessor.jvm_processAnalog_3 <- function(this, allbinaryLayerManager, gameKeyEvent, xAnalogValue) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_leftAnalog_1", xAnalogValue)
}
JR.defineMethod(SpecialAnalogLeftGameInputProcessor.jclass, "jm_processAnalog_3", SpecialAnalogLeftGameInputProcessor.jvm_processAnalog_3)



