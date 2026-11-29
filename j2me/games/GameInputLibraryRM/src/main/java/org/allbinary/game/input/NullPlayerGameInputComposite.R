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
# package org.allbinary.game.input

NullPlayerGameInputComposite.jclass <- JR.newClass("NullPlayerGameInputComposite", function() JObject.jclass, function() list(PlayerGameInputCompositeInterface.jclass),
    list(), FALSE)
NullPlayerGameInputComposite.jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE <- NULL
NullPlayerGameInputComposite.jclinitDone <- FALSE
NullPlayerGameInputComposite.jclinit <- function() {
    if (!NullPlayerGameInputComposite.jclinitDone) {
        NullPlayerGameInputComposite.jclinitDone <<- TRUE
        NullPlayerGameInputComposite.jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE <<- NullPlayerGameInputComposite.jnew_0()
    }
    invisible(NULL)
}
NullPlayerGameInputComposite.jstatic_NULL_PLAYER_GAME_INPUT_COMPOSITE <- function() { NullPlayerGameInputComposite.jclinit(); NullPlayerGameInputComposite.jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE }
NullPlayerGameInputComposite.jsetstatic_NULL_PLAYER_GAME_INPUT_COMPOSITE <- function(jvalue) { NullPlayerGameInputComposite.jclinit(); NullPlayerGameInputComposite.jcell_NULL_PLAYER_GAME_INPUT_COMPOSITE <<- jvalue; invisible(jvalue) }

NullPlayerGameInputComposite.jfields <- function(this) {
    invisible(NULL)
}
NullPlayerGameInputComposite.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullPlayerGameInputComposite.jfields(this)
    invisible(this)
}
NullPlayerGameInputComposite.jnew_0 <- function() { this <- JR.newObject(NullPlayerGameInputComposite.jclass); NullPlayerGameInputComposite.jinit_0(this); this }

NullPlayerGameInputComposite.jvm_getName_0 <- function(this) {
        return(JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
}
JR.defineMethod(NullPlayerGameInputComposite.jclass, "jm_getName_0", NullPlayerGameInputComposite.jvm_getName_0)

NullPlayerGameInputComposite.jvm_processInput_1 <- function(this, layerManager) {
}
JR.defineMethod(NullPlayerGameInputComposite.jclass, "jm_processInput_1", NullPlayerGameInputComposite.jvm_processInput_1)

NullPlayerGameInputComposite.jvm_initInputProcessors_0 <- function(this) {
}
JR.defineMethod(NullPlayerGameInputComposite.jclass, "jm_initInputProcessors_0", NullPlayerGameInputComposite.jvm_initInputProcessors_0)

NullPlayerGameInputComposite.jvm_getPlayerGameInput_0 <- function(this) {
        return(NoPlayerGameInput.jm_getInstance_0())
}
JR.defineMethod(NullPlayerGameInputComposite.jclass, "jm_getPlayerGameInput_0", NullPlayerGameInputComposite.jvm_getPlayerGameInput_0)



