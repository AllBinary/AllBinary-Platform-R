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

SWTRunnableProcessor.jclass <- JR.newClass("SWTRunnableProcessor", function() SWTProcessor.jclass, function() list(),
    list(), FALSE)
SWTRunnableProcessor.jcell_instanceR <- NULL
SWTRunnableProcessor.jclinitDone <- FALSE
SWTRunnableProcessor.jclinit <- function() {
    if (!SWTRunnableProcessor.jclinitDone) {
        SWTRunnableProcessor.jclinitDone <<- TRUE
        SWTRunnableProcessor.jcell_instanceR <<- SWTRunnableProcessor.jnew_0()
    }
    invisible(NULL)
}
SWTRunnableProcessor.jstatic_instanceR <- function() { SWTRunnableProcessor.jclinit(); SWTRunnableProcessor.jcell_instanceR }
SWTRunnableProcessor.jsetstatic_instanceR <- function(jvalue) { SWTRunnableProcessor.jclinit(); SWTRunnableProcessor.jcell_instanceR <<- jvalue; invisible(jvalue) }

SWTRunnableProcessor.jfields <- function(this) {
    invisible(NULL)
}

SWTRunnableProcessor.jinit_0 <- function(this) {
    SWTProcessor.jinit_0(this)
    SWTRunnableProcessor.jfields(this)
    invisible(this)
}
SWTRunnableProcessor.jnew_0 <- function() { this <- JR.newObject(SWTRunnableProcessor.jclass); SWTRunnableProcessor.jinit_0(this); this }

SWTRunnableProcessor.jm_getInstance_0 <- function() {
        return(SWTRunnableProcessor.jstatic_instanceR())
}

SWTRunnableProcessor.jvm_process_1 <- function(this, display) {
        JR.send(this$runnable, "jm_run_0")
}
JR.defineMethod(SWTRunnableProcessor.jclass, "jm_process_1", SWTRunnableProcessor.jvm_process_1)



