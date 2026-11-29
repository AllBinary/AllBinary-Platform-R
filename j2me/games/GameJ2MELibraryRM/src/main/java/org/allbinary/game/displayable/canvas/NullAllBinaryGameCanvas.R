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
# package org.allbinary.game.displayable.canvas

NullAllBinaryGameCanvas.jclass <- JR.newClass("NullAllBinaryGameCanvas", function() JObject.jclass, function() list(AllBinaryGameCanvasInterface.jclass),
    list(), FALSE)
NullAllBinaryGameCanvas.jcell_NULL_ALLBINARY_GAME_CANVAS <- NULL
NullAllBinaryGameCanvas.jclinitDone <- FALSE
NullAllBinaryGameCanvas.jclinit <- function() {
    if (!NullAllBinaryGameCanvas.jclinitDone) {
        NullAllBinaryGameCanvas.jclinitDone <<- TRUE
        NullAllBinaryGameCanvas.jcell_NULL_ALLBINARY_GAME_CANVAS <<- NullAllBinaryGameCanvas.jnew_0()
    }
    invisible(NULL)
}
NullAllBinaryGameCanvas.jstatic_NULL_ALLBINARY_GAME_CANVAS <- function() { NullAllBinaryGameCanvas.jclinit(); NullAllBinaryGameCanvas.jcell_NULL_ALLBINARY_GAME_CANVAS }
NullAllBinaryGameCanvas.jsetstatic_NULL_ALLBINARY_GAME_CANVAS <- function(jvalue) { NullAllBinaryGameCanvas.jclinit(); NullAllBinaryGameCanvas.jcell_NULL_ALLBINARY_GAME_CANVAS <<- jvalue; invisible(jvalue) }

NullAllBinaryGameCanvas.jfields <- function(this) {
    invisible(NULL)
}
NullAllBinaryGameCanvas.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullAllBinaryGameCanvas.jfields(this)
    invisible(this)
}
NullAllBinaryGameCanvas.jnew_0 <- function() { this <- JR.newObject(NullAllBinaryGameCanvas.jclass); NullAllBinaryGameCanvas.jinit_0(this); this }

NullAllBinaryGameCanvas.jvm_getLayerManager_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullAllBinaryGameCanvas.jclass, "jm_getLayerManager_0", NullAllBinaryGameCanvas.jvm_getLayerManager_0)

NullAllBinaryGameCanvas.jvm_addCommand_1 <- function(this, cmd) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullAllBinaryGameCanvas.jclass, "jm_addCommand_1", NullAllBinaryGameCanvas.jvm_addCommand_1)

NullAllBinaryGameCanvas.jvm_getHeight_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullAllBinaryGameCanvas.jclass, "jm_getHeight_0", NullAllBinaryGameCanvas.jvm_getHeight_0)

NullAllBinaryGameCanvas.jvm_getWidth_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullAllBinaryGameCanvas.jclass, "jm_getWidth_0", NullAllBinaryGameCanvas.jvm_getWidth_0)

NullAllBinaryGameCanvas.jvm_removeCommand_1 <- function(this, cmd) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullAllBinaryGameCanvas.jclass, "jm_removeCommand_1", NullAllBinaryGameCanvas.jvm_removeCommand_1)

NullAllBinaryGameCanvas.jvm_setCommandListener_1 <- function(this, l) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(NullAllBinaryGameCanvas.jclass, "jm_setCommandListener_1", NullAllBinaryGameCanvas.jvm_setCommandListener_1)



