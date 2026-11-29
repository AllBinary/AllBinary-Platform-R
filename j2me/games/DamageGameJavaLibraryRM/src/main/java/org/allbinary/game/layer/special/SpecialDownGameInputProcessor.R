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

SpecialDownGameInputProcessor.jclass <- JR.newClass("SpecialDownGameInputProcessor", function() SpecialGameInputProcessor.jclass, function() list(),
    list(), FALSE)
SpecialDownGameInputProcessor.jclinitDone <- FALSE
SpecialDownGameInputProcessor.jclinit <- function() {
    if (!SpecialDownGameInputProcessor.jclinitDone) {
        SpecialDownGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialDownGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
}

SpecialDownGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
        SpecialGameInputProcessor.jinit_1(this, collidableDestroyableDamageableLayer)
        SpecialDownGameInputProcessor.jfields(this)
    invisible(this)
}
SpecialDownGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialDownGameInputProcessor.jclass); SpecialDownGameInputProcessor.jinit_1(this, jp1); this }

SpecialDownGameInputProcessor.jvm_processEvent_2 <- function(this, allbinaryLayerManager, gameKeyEvent) {
        JR.send(this$collidableDestroyableDamageableLayer, "jm_down_0")
}
JR.defineMethod(SpecialDownGameInputProcessor.jclass, "jm_processEvent_2", SpecialDownGameInputProcessor.jvm_processEvent_2)



