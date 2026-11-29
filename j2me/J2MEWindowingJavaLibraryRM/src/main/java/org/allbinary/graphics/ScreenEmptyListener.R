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
# package org.allbinary.graphics

ScreenEmptyListener.jclass <- JR.newClass("ScreenEmptyListener", function() JObject.jclass, function() list(ScreenListenerInterface.jclass),
    list(), FALSE)
ScreenEmptyListener.jclinitDone <- FALSE
ScreenEmptyListener.jclinit <- function() {
    if (!ScreenEmptyListener.jclinitDone) {
        ScreenEmptyListener.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ScreenEmptyListener.jfields <- function(this) {
    invisible(NULL)
}
ScreenEmptyListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScreenEmptyListener.jfields(this)
    invisible(this)
}
ScreenEmptyListener.jnew_0 <- function() { this <- JR.newObject(ScreenEmptyListener.jclass); ScreenEmptyListener.jinit_0(this); this }

ScreenEmptyListener.jvm_onFullScreen_1 <- function(this, isFullScreen) {
}
JR.defineMethod(ScreenEmptyListener.jclass, "jm_onFullScreen_1", ScreenEmptyListener.jvm_onFullScreen_1)

ScreenEmptyListener.jvm_onFullScreenDisplay_0 <- function(this) {
}
JR.defineMethod(ScreenEmptyListener.jclass, "jm_onFullScreenDisplay_0", ScreenEmptyListener.jvm_onFullScreenDisplay_0)



