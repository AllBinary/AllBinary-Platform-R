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
# package org.allbinary.thread

ABRunnable.jclass <- JR.newClass("ABRunnable", function() JObject.jclass, function() list(RunnableInterface.jclass),
    list(running = FALSE), FALSE)
ABRunnable.jclinitDone <- FALSE
ABRunnable.jclinit <- function() {
    if (!ABRunnable.jclinitDone) {
        ABRunnable.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ABRunnable.jfields <- function(this) {
    this$running <- FALSE
    invisible(NULL)
}
ABRunnable.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ABRunnable.jfields(this)
    invisible(this)
}
ABRunnable.jnew_0 <- function() { this <- JR.newObject(ABRunnable.jclass); ABRunnable.jinit_0(this); this }

ABRunnable.jvm_setThread_1 <- function(this, thread) {
}
JR.defineMethod(ABRunnable.jclass, "jm_setThread_1", ABRunnable.jvm_setThread_1)

ABRunnable.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(ABRunnable.jclass, "jm_isRunning_0", ABRunnable.jvm_isRunning_0)

ABRunnable.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(ABRunnable.jclass, "jm_setRunning_1", ABRunnable.jvm_setRunning_1)

ABRunnable.jvm_run_0 <- function(this) {
}
JR.defineMethod(ABRunnable.jclass, "jm_run_0", ABRunnable.jvm_run_0)

ABRunnable.jvm_getType_0 <- function(this) {
        return(JR.i32(-1))
}
JR.defineMethod(ABRunnable.jclass, "jm_getType_0", ABRunnable.jvm_getType_0)



