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
# package org.allbinary.logic.util.event

NullEventListener.jclass <- JR.newClass("NullEventListener", function() JObject.jclass, function() list(EventListenerInterface.jclass),
    list(), FALSE)
NullEventListener.jcell_NULL_EVENT_LISTENER <- NULL
NullEventListener.jclinitDone <- FALSE
NullEventListener.jclinit <- function() {
    if (!NullEventListener.jclinitDone) {
        NullEventListener.jclinitDone <<- TRUE
        NullEventListener.jcell_NULL_EVENT_LISTENER <<- NullEventListener.jnew_0()
    }
    invisible(NULL)
}
NullEventListener.jstatic_NULL_EVENT_LISTENER <- function() { NullEventListener.jclinit(); NullEventListener.jcell_NULL_EVENT_LISTENER }
NullEventListener.jsetstatic_NULL_EVENT_LISTENER <- function(jvalue) { NullEventListener.jclinit(); NullEventListener.jcell_NULL_EVENT_LISTENER <<- jvalue; invisible(jvalue) }

NullEventListener.jfields <- function(this) {
    invisible(NULL)
}
NullEventListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullEventListener.jfields(this)
    invisible(this)
}
NullEventListener.jnew_0 <- function() { this <- JR.newObject(NullEventListener.jclass); NullEventListener.jinit_0(this); this }

NullEventListener.jvm_onEvent_1 <- function(this, eventObject) {
}
JR.defineMethod(NullEventListener.jclass, "jm_onEvent_1", NullEventListener.jvm_onEvent_1)



