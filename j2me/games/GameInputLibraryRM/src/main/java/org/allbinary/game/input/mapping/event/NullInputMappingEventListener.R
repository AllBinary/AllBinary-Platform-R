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
# package org.allbinary.game.input.mapping.event

NullInputMappingEventListener.jclass <- JR.newClass("NullInputMappingEventListener", function() JObject.jclass, function() list(InputMappingEventListenerInterface.jclass),
    list(), FALSE)
NullInputMappingEventListener.jcell_NULL_INPUT_MAPPING_EVENT_LISTENER <- NULL
NullInputMappingEventListener.jclinitDone <- FALSE
NullInputMappingEventListener.jclinit <- function() {
    if (!NullInputMappingEventListener.jclinitDone) {
        NullInputMappingEventListener.jclinitDone <<- TRUE
        NullInputMappingEventListener.jcell_NULL_INPUT_MAPPING_EVENT_LISTENER <<- NullInputMappingEventListener.jnew_0()
    }
    invisible(NULL)
}
NullInputMappingEventListener.jstatic_NULL_INPUT_MAPPING_EVENT_LISTENER <- function() { NullInputMappingEventListener.jclinit(); NullInputMappingEventListener.jcell_NULL_INPUT_MAPPING_EVENT_LISTENER }
NullInputMappingEventListener.jsetstatic_NULL_INPUT_MAPPING_EVENT_LISTENER <- function(jvalue) { NullInputMappingEventListener.jclinit(); NullInputMappingEventListener.jcell_NULL_INPUT_MAPPING_EVENT_LISTENER <<- jvalue; invisible(jvalue) }

NullInputMappingEventListener.jfields <- function(this) {
    invisible(NULL)
}
NullInputMappingEventListener.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullInputMappingEventListener.jfields(this)
    invisible(this)
}
NullInputMappingEventListener.jnew_0 <- function() { this <- JR.newObject(NullInputMappingEventListener.jclass); NullInputMappingEventListener.jinit_0(this); this }

NullInputMappingEventListener.jvm_onInputMappingEvent_1 <- function(this, inputMappingEvent) {
}
JR.defineMethod(NullInputMappingEventListener.jclass, "jm_onInputMappingEvent_1", NullInputMappingEventListener.jvm_onInputMappingEvent_1)

NullInputMappingEventListener.jvm_onEvent_1 <- function(this, eventObject) {
}
JR.defineMethod(NullInputMappingEventListener.jclass, "jm_onEvent_1", NullInputMappingEventListener.jvm_onEvent_1)



