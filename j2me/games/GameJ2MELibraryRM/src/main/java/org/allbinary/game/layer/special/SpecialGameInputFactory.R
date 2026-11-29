# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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

SpecialGameInputFactory.jclass <- JR.newClass("SpecialGameInputFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
SpecialGameInputFactory.jcell_NO_SPECIAL_GAME_INPUT <- NULL
SpecialGameInputFactory.jclinitDone <- FALSE
SpecialGameInputFactory.jclinit <- function() {
    if (!SpecialGameInputFactory.jclinitDone) {
        SpecialGameInputFactory.jclinitDone <<- TRUE
        SpecialGameInputFactory.jcell_NO_SPECIAL_GAME_INPUT <<- SpecialGameInput.jnew_0()
    }
    invisible(NULL)
}
SpecialGameInputFactory.jstatic_NO_SPECIAL_GAME_INPUT <- function() { SpecialGameInputFactory.jclinit(); SpecialGameInputFactory.jcell_NO_SPECIAL_GAME_INPUT }
SpecialGameInputFactory.jsetstatic_NO_SPECIAL_GAME_INPUT <- function(jvalue) { SpecialGameInputFactory.jclinit(); SpecialGameInputFactory.jcell_NO_SPECIAL_GAME_INPUT <<- jvalue; invisible(jvalue) }

SpecialGameInputFactory.jfields <- function(this) {
    invisible(NULL)
}
SpecialGameInputFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SpecialGameInputFactory.jfields(this)
    invisible(this)
}
SpecialGameInputFactory.jnew_0 <- function() { this <- JR.newObject(SpecialGameInputFactory.jclass); SpecialGameInputFactory.jinit_0(this); this }



