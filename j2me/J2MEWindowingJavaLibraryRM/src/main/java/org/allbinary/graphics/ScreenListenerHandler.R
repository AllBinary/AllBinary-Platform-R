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

ScreenListenerHandler.jclass <- JR.newClass("ScreenListenerHandler", function() JObject.jclass, function() list(),
    list(screenListenerInterface = NULL), FALSE)
ScreenListenerHandler.jcell_instance <- NULL
ScreenListenerHandler.jclinitDone <- FALSE
ScreenListenerHandler.jclinit <- function() {
    if (!ScreenListenerHandler.jclinitDone) {
        ScreenListenerHandler.jclinitDone <<- TRUE
        ScreenListenerHandler.jcell_instance <<- ScreenListenerHandler.jnew_0()
    }
    invisible(NULL)
}
ScreenListenerHandler.jstatic_instance <- function() { ScreenListenerHandler.jclinit(); ScreenListenerHandler.jcell_instance }
ScreenListenerHandler.jsetstatic_instance <- function(jvalue) { ScreenListenerHandler.jclinit(); ScreenListenerHandler.jcell_instance <<- jvalue; invisible(jvalue) }

ScreenListenerHandler.jfields <- function(this) {
    this$screenListenerInterface <- ScreenEmptyListener.jnew_0()
    invisible(NULL)
}
ScreenListenerHandler.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ScreenListenerHandler.jfields(this)
    invisible(this)
}
ScreenListenerHandler.jnew_0 <- function() { this <- JR.newObject(ScreenListenerHandler.jclass); ScreenListenerHandler.jinit_0(this); this }

ScreenListenerHandler.jm_getInstance_0 <- function() {
        return(ScreenListenerHandler.jstatic_instance())
}

ScreenListenerHandler.jvm_setListener_1 <- function(this, screenListenerInterface) {
        this$screenListenerInterface <- screenListenerInterface
}
JR.defineMethod(ScreenListenerHandler.jclass, "jm_setListener_1", ScreenListenerHandler.jvm_setListener_1)

ScreenListenerHandler.jvm_fireWithState_1 <- function(this, isFullScreen) {
        JR.send(this$screenListenerInterface, "jm_onFullScreen_1", isFullScreen)
}
JR.defineMethod(ScreenListenerHandler.jclass, "jm_fireWithState_1", ScreenListenerHandler.jvm_fireWithState_1)

ScreenListenerHandler.jvm_fire_0 <- function(this) {
        JR.send(this$screenListenerInterface, "jm_onFullScreenDisplay_0")
}
JR.defineMethod(ScreenListenerHandler.jclass, "jm_fire_0", ScreenListenerHandler.jvm_fire_0)



