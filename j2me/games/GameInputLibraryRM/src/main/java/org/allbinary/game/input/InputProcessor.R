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
# package org.allbinary.game.input

InputProcessor.jclass <- JR.newClass("InputProcessor", function() JObject.jclass, function() list(),
    list(gameInputStrings = NULL), FALSE)
InputProcessor.jclinitDone <- FALSE
InputProcessor.jclinit <- function() {
    if (!InputProcessor.jclinitDone) {
        InputProcessor.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputProcessor.jfields <- function(this) {
    this$gameInputStrings <- GameInputStrings.jm_getInstance_0()
    invisible(NULL)
}
InputProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputProcessor.jfields(this)
    invisible(this)
}
InputProcessor.jnew_0 <- function() { this <- JR.newObject(InputProcessor.jclass); InputProcessor.jinit_0(this); this }

InputProcessor.jvm_keyPressedByDevice_2 <- function(this, keyCode, deviceId) {
}
JR.defineMethod(InputProcessor.jclass, "jm_keyPressedByDevice_2", InputProcessor.jvm_keyPressedByDevice_2)

InputProcessor.jvm_keyReleasedByDevice_3 <- function(this, canvas, keyCode, deviceId) {
}
JR.defineMethod(InputProcessor.jclass, "jm_keyReleasedByDevice_3", InputProcessor.jvm_keyReleasedByDevice_3)



