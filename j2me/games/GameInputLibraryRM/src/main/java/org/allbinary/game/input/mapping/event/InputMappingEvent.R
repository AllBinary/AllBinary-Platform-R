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
# package org.allbinary.game.input.mapping.event

InputMappingEvent.jclass <- JR.newClass("InputMappingEvent", function() AllBinaryEventObject.jclass, function() list(),
    list(inputToGameKeyMapping = NULL), FALSE)
InputMappingEvent.jclinitDone <- FALSE
InputMappingEvent.jclinit <- function() {
    if (!InputMappingEvent.jclinitDone) {
        InputMappingEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InputMappingEvent.jfields <- function(this) {
    this$inputToGameKeyMapping <- InputToGameKeyMapping.jm_getNullInstance_0()
    invisible(NULL)
}

InputMappingEvent.jinit_1 <- function(this, anyType) {
        AllBinaryEventObject.jinit_1(this, anyType)
        InputMappingEvent.jfields(this)
    invisible(this)
}
InputMappingEvent.jnew_1 <- function(jp1) { this <- JR.newObject(InputMappingEvent.jclass); InputMappingEvent.jinit_1(this, jp1); this }

InputMappingEvent.jvm_setInputToGameKeyMapping_1 <- function(this, inputToGameKeyMapping) {
        this$inputToGameKeyMapping <- inputToGameKeyMapping
}
JR.defineMethod(InputMappingEvent.jclass, "jm_setInputToGameKeyMapping_1", InputMappingEvent.jvm_setInputToGameKeyMapping_1)

InputMappingEvent.jvm_getInputToGameKeyMapping_0 <- function(this) {
        return(this$inputToGameKeyMapping)
}
JR.defineMethod(InputMappingEvent.jclass, "jm_getInputToGameKeyMapping_0", InputMappingEvent.jvm_getInputToGameKeyMapping_0)



