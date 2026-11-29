# 
# AllBinary Open License Version 1 
# Copyright (c) 2006 AllBinary 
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
# package org.allbinary.game.layer.unit

UnitGameInputProcessor.jclass <- JR.newClass("UnitGameInputProcessor", function() GameInputProcessor.jclass, function() list(),
    list(unitLayer = NULL), FALSE)
UnitGameInputProcessor.jclinitDone <- FALSE
UnitGameInputProcessor.jclinit <- function() {
    if (!UnitGameInputProcessor.jclinitDone) {
        UnitGameInputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UnitGameInputProcessor.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

UnitGameInputProcessor.jinit_1 <- function(this, unitLayer) {
    GameInputProcessor.jinit_0(this)
    UnitGameInputProcessor.jfields(this)
        this$unitLayer <- unitLayer
    invisible(this)
}
UnitGameInputProcessor.jnew_1 <- function(jp1) { this <- JR.newObject(UnitGameInputProcessor.jclass); UnitGameInputProcessor.jinit_1(this, jp1); this }



