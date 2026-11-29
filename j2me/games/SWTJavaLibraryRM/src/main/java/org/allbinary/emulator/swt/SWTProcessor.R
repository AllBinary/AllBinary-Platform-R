# 
# AllBinary Open License Version 1 
# Copyright (c) 2022 AllBinary 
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
# package org.allbinary.emulator.swt

SWTProcessor.jclass <- JR.newClass("SWTProcessor", function() JObject.jclass, function() list(),
    list(runnable = NULL), FALSE)
SWTProcessor.jcell_instance <- NULL
SWTProcessor.jclinitDone <- FALSE
SWTProcessor.jclinit <- function() {
    if (!SWTProcessor.jclinitDone) {
        SWTProcessor.jclinitDone <<- TRUE
        SWTProcessor.jcell_instance <<- SWTProcessor.jnew_0()
    }
    invisible(NULL)
}
SWTProcessor.jstatic_instance <- function() { SWTProcessor.jclinit(); SWTProcessor.jcell_instance }
SWTProcessor.jsetstatic_instance <- function(jvalue) { SWTProcessor.jclinit(); SWTProcessor.jcell_instance <<- jvalue; invisible(jvalue) }

SWTProcessor.jfields <- function(this) {
    this$runnable <- NullRunnable.jm_getInstance_0()
    invisible(NULL)
}

SWTProcessor.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SWTProcessor.jfields(this)
    invisible(this)
}
SWTProcessor.jnew_0 <- function() { this <- JR.newObject(SWTProcessor.jclass); SWTProcessor.jinit_0(this); this }

SWTProcessor.jm_getInstance_0 <- function() {
        return(SWTProcessor.jstatic_instance())
}

SWTProcessor.jvm_process_1 <- function(this, display) {
        JR.send(display, "jm_sleep_0")
}
JR.defineMethod(SWTProcessor.jclass, "jm_process_1", SWTProcessor.jvm_process_1)



