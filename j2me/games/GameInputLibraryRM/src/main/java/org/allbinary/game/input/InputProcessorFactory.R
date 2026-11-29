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

InputProcessorFactory.jclass <- JR.newClass("InputProcessorFactory", function() JObject.jclass, function() list(),
    list(inputProcessor = NULL), FALSE)
InputProcessorFactory.jcell_instance <- NULL
InputProcessorFactory.jclinitDone <- FALSE
InputProcessorFactory.jclinit <- function() {
    if (!InputProcessorFactory.jclinitDone) {
        InputProcessorFactory.jclinitDone <<- TRUE
        InputProcessorFactory.jcell_instance <<- InputProcessorFactory.jnew_0()
    }
    invisible(NULL)
}
InputProcessorFactory.jstatic_instance <- function() { InputProcessorFactory.jclinit(); InputProcessorFactory.jcell_instance }
InputProcessorFactory.jsetstatic_instance <- function(jvalue) { InputProcessorFactory.jclinit(); InputProcessorFactory.jcell_instance <<- jvalue; invisible(jvalue) }

InputProcessorFactory.jfields <- function(this) {
    this$inputProcessor <- InputProcessor.jnew_0()
    invisible(NULL)
}
InputProcessorFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    InputProcessorFactory.jfields(this)
    invisible(this)
}
InputProcessorFactory.jnew_0 <- function() { this <- JR.newObject(InputProcessorFactory.jclass); InputProcessorFactory.jinit_0(this); this }

InputProcessorFactory.jm_getInstance_0 <- function() {
        return(InputProcessorFactory.jstatic_instance())
}

InputProcessorFactory.jvm_getInputProcessor_0 <- function(this) {
        return(this$inputProcessor)
}
JR.defineMethod(InputProcessorFactory.jclass, "jm_getInputProcessor_0", InputProcessorFactory.jvm_getInputProcessor_0)



