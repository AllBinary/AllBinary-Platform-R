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

SpecialGameInputInterfaceProcessor.jclass <- JR.newClass("SpecialGameInputInterfaceProcessor", function() GameInputProcessor.jclass, function() list(),
    list(specialGameInputInterface = NULL), FALSE)
SpecialGameInputInterfaceProcessor.jclinitDone <- FALSE
SpecialGameInputInterfaceProcessor.jclinit <- function() {
    if (!SpecialGameInputInterfaceProcessor.jclinitDone) {
        SpecialGameInputInterfaceProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SpecialGameInputInterfaceProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SpecialGameInputInterfaceProcessor.jinit_1 <- function(this, collidableDestroyableDamageableLayer) {
    GameInputProcessor.jinit_0(this)
    SpecialGameInputInterfaceProcessor.jfields(this)
        this$specialGameInputInterface <- collidableDestroyableDamageableLayer
    invisible(this)
}
SpecialGameInputInterfaceProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(SpecialGameInputInterfaceProcessor.jclass); SpecialGameInputInterfaceProcessor.jinit_1(this, jp1); this }



