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

SpecialAnalogRightTriggerGameInputProcessor.jclass <- JR.newClass("SpecialAnalogRightTriggerGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialAnalogRightTriggerGameInputProcessor.jclinitDone <- FALSE
SpecialAnalogRightTriggerGameInputProcessor.jclinit <- function() {
    if (!SpecialAnalogRightTriggerGameInputProcessor.jclinitDone) {
        SpecialAnalogRightTriggerGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialAnalogRightTriggerGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialAnalogRightTriggerGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialAnalogRightTriggerGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialAnalogRightTriggerGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialAnalogRightTriggerGameInputProcessor.jclass); SpecialAnalogRightTriggerGameInputProcessor.jinit_1(this, jp1); this }

SpecialAnalogRightTriggerGameInputProcessor.jvm_processAnalog_3 <- function(this, allbinaryLayerManager, gameKeyEvent, yAnalogValue) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_rightTrigger_3", allbinaryLayerManager, gameKeyEvent, yAnalogValue)
}
JR.defineMethod(SpecialAnalogRightTriggerGameInputProcessor.jclass, "jm_processAnalog_3", SpecialAnalogRightTriggerGameInputProcessor.jvm_processAnalog_3)



