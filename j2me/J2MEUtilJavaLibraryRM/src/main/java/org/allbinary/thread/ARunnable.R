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

ARunnable.jclass <- JR.newClass("ARunnable", function() JObject.jclass, function() list(Runnable.jclass),
    list(), FALSE)
ARunnable.jclinitDone <- FALSE
ARunnable.jclinit <- function() {
    if (!ARunnable.jclinitDone) {
        ARunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ARunnable.jfields <- function(this) {
    invisible(NULL)
}
ARunnable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ARunnable.jfields(this)
    invisible(this)
}
ARunnable.jnew_0 <- function() { this <- JR.newObject(ARunnable.jclass); ARunnable.jinit_0(this); this }

ARunnable.jvm_run_0 <- function(this) {
}
JR.defineMethod(ARunnable.jclass, "jm_run_0", ARunnable.jvm_run_0)



