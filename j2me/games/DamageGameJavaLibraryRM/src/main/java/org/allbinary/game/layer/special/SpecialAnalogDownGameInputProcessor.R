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

SpecialAnalogDownGameInputProcessor.jclass <- JR.newClass("SpecialAnalogDownGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialAnalogDownGameInputProcessor.jclinitDone <- FALSE
SpecialAnalogDownGameInputProcessor.jclinit <- function() {
    if (!SpecialAnalogDownGameInputProcessor.jclinitDone) {
        SpecialAnalogDownGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialAnalogDownGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialAnalogDownGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialAnalogDownGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialAnalogDownGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialAnalogDownGameInputProcessor.jclass); SpecialAnalogDownGameInputProcessor.jinit_1(this, jp1); this }

SpecialAnalogDownGameInputProcessor.jvm_processAnalog_3 <- function(this, allbinaryLayerManager, gameKeyEvent, yAnalogValue) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_downAnalog_1", yAnalogValue)
}
JR.defineMethod(SpecialAnalogDownGameInputProcessor.jclass, "jm_processAnalog_3", SpecialAnalogDownGameInputProcessor.jvm_processAnalog_3)



