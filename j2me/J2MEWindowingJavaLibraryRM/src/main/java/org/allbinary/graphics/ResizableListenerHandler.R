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

ResizableListenerHandler.jclass <- JR.newClass("ResizableListenerHandler", function() JObject.jclass, function() list(),
    list(), FALSE)
ResizableListenerHandler.jcell_instance <- NULL
ResizableListenerHandler.jclinitDone <- FALSE
ResizableListenerHandler.jclinit <- function() {
    if (!ResizableListenerHandler.jclinitDone) {
        ResizableListenerHandler.jclinitDone <<- TRUE
        ResizableListenerHandler.jcell_instance <<- ResizableListenerHandler.jnew_0()
    }
    invisible(NULL)
}
ResizableListenerHandler.jstatic_instance <- function() { ResizableListenerHandler.jclinit(); ResizableListenerHandler.jcell_instance }
ResizableListenerHandler.jsetstatic_instance <- function(jvalue) { ResizableListenerHandler.jclinit(); ResizableListenerHandler.jcell_instance <<- jvalue; invisible(jvalue) }

ResizableListenerHandler.jfields <- function(this) {
    invisible(NULL)
}
ResizableListenerHandler.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ResizableListenerHandler.jfields(this)
    invisible(this)
}
ResizableListenerHandler.jnew_0 <- function() { this <- JR.newObject(ResizableListenerHandler.jclass); ResizableListenerHandler.jinit_0(this); this }

ResizableListenerHandler.jm_getInstance_0 <- function() {
        return(ResizableListenerHandler.jstatic_instance())
}

ResizableListenerHandler.jvm_setListener_1 <- function(this, resizableListenerInterface) {
}
JR.defineMethod(ResizableListenerHandler.jclass, "jm_setListener_1", ResizableListenerHandler.jvm_setListener_1)

ResizableListenerHandler.jvm_fire_1 <- function(this, isFullScreen) {
}
JR.defineMethod(ResizableListenerHandler.jclass, "jm_fire_1", ResizableListenerHandler.jvm_fire_1)

ResizableListenerHandler.jvm_fireEvent_1 <- function(this, value) {
}
JR.defineMethod(ResizableListenerHandler.jclass, "jm_fireEvent_1", ResizableListenerHandler.jvm_fireEvent_1)



