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

SWTProcessorUtil.jclass <- JR.newClass("SWTProcessorUtil", function() JObject.jclass, function() list(),
    list(swtProcessor = NULL), FALSE)
SWTProcessorUtil.jcell_instance <- NULL
SWTProcessorUtil.jclinitDone <- FALSE
SWTProcessorUtil.jclinit <- function() {
    if (!SWTProcessorUtil.jclinitDone) {
        SWTProcessorUtil.jclinitDone <<- TRUE
        SWTProcessorUtil.jcell_instance <<- SWTProcessorUtil.jnew_0()
    }
    invisible(NULL)
}
SWTProcessorUtil.jstatic_instance <- function() { SWTProcessorUtil.jclinit(); SWTProcessorUtil.jcell_instance }
SWTProcessorUtil.jsetstatic_instance <- function(jvalue) { SWTProcessorUtil.jclinit(); SWTProcessorUtil.jcell_instance <<- jvalue; invisible(jvalue) }

SWTProcessorUtil.jfields <- function(this) {
    this$swtProcessor <- SWTProcessor.jm_getInstance_0()
    invisible(NULL)
}
SWTProcessorUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SWTProcessorUtil.jfields(this)
    invisible(this)
}
SWTProcessorUtil.jnew_0 <- function() { this <- JR.newObject(SWTProcessorUtil.jclass); SWTProcessorUtil.jinit_0(this); this }

SWTProcessorUtil.jm_getInstance_0 <- function() {
        return(SWTProcessorUtil.jstatic_instance())
}



