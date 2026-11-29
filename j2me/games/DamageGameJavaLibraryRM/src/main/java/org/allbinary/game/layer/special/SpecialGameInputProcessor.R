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

SpecialGameInputProcessor.jclass <- JR.newClass("SpecialGameInputProcessor", function() GameInputProcessor.jclass, function() list(),
    list(collidableDestroyableDamageableLayer = NULL), FALSE)
SpecialGameInputProcessor.jclinitDone <- FALSE
SpecialGameInputProcessor.jclinit <- function() {
    if (!SpecialGameInputProcessor.jclinitDone) {
        SpecialGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SpecialGameInputProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
    GameInputProcessor.jinit_0(this)
    SpecialGameInputProcessor.jfields(this)
        this$collidableDestroyableDamageableLayer <- collidableDestroyableDamageableLayer
    invisible(this)
}
SpecialGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialGameInputProcessor.jclass); SpecialGameInputProcessor.jinit_1(this, jp1); this }



