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
# package org.allbinary.thread

NullABRunnable.jclass <- JR.newClass("NullABRunnable", function() ABRunnable.jclass, function() list(),
    list(), FALSE)
NullABRunnable.jcell_instance <- NULL
NullABRunnable.jclinitDone <- FALSE
NullABRunnable.jclinit <- function() {
    if (!NullABRunnable.jclinitDone) {
        NullABRunnable.jclinitDone <<- TRUE
        NullABRunnable.jcell_instance <<- NullABRunnable.jnew_0()
    }
    invisible(NULL)
}
NullABRunnable.jstatic_instance <- function() { NullABRunnable.jclinit(); NullABRunnable.jcell_instance }
NullABRunnable.jsetstatic_instance <- function(jvalue) { NullABRunnable.jclinit(); NullABRunnable.jcell_instance <<- jvalue; invisible(jvalue) }

NullABRunnable.jfields <- function(this) {
    invisible(NULL)
}
NullABRunnable.jinit_0 <- function(this) {
    ABRunnable.jinit_0(this)
    NullABRunnable.jfields(this)
    invisible(this)
}
NullABRunnable.jnew_0 <- function() { this <- JR.newObject(NullABRunnable.jclass); NullABRunnable.jinit_0(this); this }

NullABRunnable.jm_getInstance_0 <- function() {
        return(NullABRunnable.jstatic_instance())
}

NullABRunnable.jvm_isRunning_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NullABRunnable.jclass, "jm_isRunning_0", NullABRunnable.jvm_isRunning_0)



