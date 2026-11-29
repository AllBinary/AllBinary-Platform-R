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

SpecialAnalogLeftTriggerGameInputProcessor.jclass <- JR.newClass("SpecialAnalogLeftTriggerGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialAnalogLeftTriggerGameInputProcessor.jclinitDone <- FALSE
SpecialAnalogLeftTriggerGameInputProcessor.jclinit <- function() {
    if (!SpecialAnalogLeftTriggerGameInputProcessor.jclinitDone) {
        SpecialAnalogLeftTriggerGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialAnalogLeftTriggerGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialAnalogLeftTriggerGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialAnalogLeftTriggerGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialAnalogLeftTriggerGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialAnalogLeftTriggerGameInputProcessor.jclass); SpecialAnalogLeftTriggerGameInputProcessor.jinit_1(this, jp1); this }

SpecialAnalogLeftTriggerGameInputProcessor.jvm_processAnalog_3 <- function(this, allbinaryLayerManager, gameKeyEvent, yAnalogValue) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_leftTrigger_3", allbinaryLayerManager, gameKeyEvent, yAnalogValue)
}
JR.defineMethod(SpecialAnalogLeftTriggerGameInputProcessor.jclass, "jm_processAnalog_3", SpecialAnalogLeftTriggerGameInputProcessor.jvm_processAnalog_3)



