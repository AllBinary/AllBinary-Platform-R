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

SpecialAnalogRightGameInputProcessor.jclass <- JR.newClass("SpecialAnalogRightGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialAnalogRightGameInputProcessor.jclinitDone <- FALSE
SpecialAnalogRightGameInputProcessor.jclinit <- function() {
    if (!SpecialAnalogRightGameInputProcessor.jclinitDone) {
        SpecialAnalogRightGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialAnalogRightGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialAnalogRightGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialAnalogRightGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialAnalogRightGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialAnalogRightGameInputProcessor.jclass); SpecialAnalogRightGameInputProcessor.jinit_1(this, jp1); this }

SpecialAnalogRightGameInputProcessor.jvm_processAnalog_3 <- function(this, allbinaryLayerManager, gameKeyEvent, xAnalogValue) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_rightAnalog_1", xAnalogValue)
}
JR.defineMethod(SpecialAnalogRightGameInputProcessor.jclass, "jm_processAnalog_3", SpecialAnalogRightGameInputProcessor.jvm_processAnalog_3)



