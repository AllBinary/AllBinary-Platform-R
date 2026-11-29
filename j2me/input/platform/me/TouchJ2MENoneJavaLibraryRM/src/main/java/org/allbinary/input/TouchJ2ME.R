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
# package org.allbinary.input

#TouchJ2MENone
TouchJ2ME.jclass <- JR.newClass("TouchJ2ME", function() JObject.jclass, function() list(),
    list(), FALSE)
TouchJ2ME.jclinitDone <- FALSE
TouchJ2ME.jclinit <- function() {
    if (!TouchJ2ME.jclinitDone) {
        TouchJ2ME.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TouchJ2ME.jfields <- function(this) {
    invisible(NULL)
}

TouchJ2ME.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TouchJ2ME.jfields(this)
    invisible(this)
}
TouchJ2ME.jnew_0 <- function() { this <- JR.newObject(TouchJ2ME.jclass); TouchJ2ME.jinit_0(this); this }

TouchJ2ME.jvm_pointerDragged_2 <- function(this, x, y) {
}
JR.defineMethod(TouchJ2ME.jclass, "jm_pointerDragged_2", TouchJ2ME.jvm_pointerDragged_2)

TouchJ2ME.jvm_pointerPressed_2 <- function(this, x, y) {
}
JR.defineMethod(TouchJ2ME.jclass, "jm_pointerPressed_2", TouchJ2ME.jvm_pointerPressed_2)

TouchJ2ME.jvm_pointerReleased_2 <- function(this, x, y) {
}
JR.defineMethod(TouchJ2ME.jclass, "jm_pointerReleased_2", TouchJ2ME.jvm_pointerReleased_2)



