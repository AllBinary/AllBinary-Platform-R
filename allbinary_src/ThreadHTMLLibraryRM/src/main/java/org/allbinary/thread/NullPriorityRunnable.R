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

NullPriorityRunnable.jclass <- JR.newClass("NullPriorityRunnable", function() JObject.jclass, function() list(PriorityRunnable.jclass),
    list(), FALSE)
NullPriorityRunnable.jclinitDone <- FALSE
NullPriorityRunnable.jclinit <- function() {
    if (!NullPriorityRunnable.jclinitDone) {
        NullPriorityRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NullPriorityRunnable.jfields <- function(this) {
    invisible(NULL)
}
NullPriorityRunnable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullPriorityRunnable.jfields(this)
    invisible(this)
}
NullPriorityRunnable.jnew_0 <- function() { this <- JR.newObject(NullPriorityRunnable.jclass); NullPriorityRunnable.jinit_0(this); this }

NullPriorityRunnable.jvm_getPriority_0 <- function(this) {
        return(0)
}
JR.defineMethod(NullPriorityRunnable.jclass, "jm_getPriority_0", NullPriorityRunnable.jvm_getPriority_0)

NullPriorityRunnable.jvm_isDone_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(NullPriorityRunnable.jclass, "jm_isDone_0", NullPriorityRunnable.jvm_isDone_0)

NullPriorityRunnable.jvm_reset_0 <- function(this) {
}
JR.defineMethod(NullPriorityRunnable.jclass, "jm_reset_0", NullPriorityRunnable.jvm_reset_0)

NullPriorityRunnable.jvm_run_0 <- function(this) {
}
JR.defineMethod(NullPriorityRunnable.jclass, "jm_run_0", NullPriorityRunnable.jvm_run_0)



