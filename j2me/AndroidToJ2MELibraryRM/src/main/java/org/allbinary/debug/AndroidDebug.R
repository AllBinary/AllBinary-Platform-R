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
# package org.allbinary.debug

AndroidDebug.jclass <- JR.newClass("AndroidDebug", function() JObject.jclass, function() list(DebugInterface.jclass),
    list(startTime = 0, running = FALSE, bufferSize = 0), FALSE)
AndroidDebug.jclinitDone <- FALSE
AndroidDebug.jclinit <- function() {
    if (!AndroidDebug.jclinitDone) {
        AndroidDebug.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AndroidDebug.jfields <- function(this) {
    this$startTime <- Long.jstatic_MAX_VALUE()
    this$running <- FALSE
    this$bufferSize <- JR.imul(JR.imul(32, 1024), 1024)
    invisible(NULL)
}
AndroidDebug.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AndroidDebug.jfields(this)
    invisible(this)
}
AndroidDebug.jnew_0 <- function() { this <- JR.newObject(AndroidDebug.jclass); AndroidDebug.jinit_0(this); this }

AndroidDebug.jvm_start_0 <- function(this) {
        JR.send(this, "jm_setStartTime_1", System.jm_currentTimeMillis_0())
        Debug.jm_startMethodTracing_2("trace", this$bufferSize)
        JR.send(this, "jm_setRunning_1", TRUE)
}
JR.defineMethod(AndroidDebug.jclass, "jm_start_0", AndroidDebug.jvm_start_0)

AndroidDebug.jvm_stop_0 <- function(this) {
        this$startTime <- Long.jstatic_MAX_VALUE()
        Debug.jm_stopMethodTracing_0()
        JR.send(this, "jm_setRunning_1", FALSE)
}
JR.defineMethod(AndroidDebug.jclass, "jm_stop_0", AndroidDebug.jvm_stop_0)

AndroidDebug.jvm_getMaxTime_0 <- function(this) {
        return(120000)
}
JR.defineMethod(AndroidDebug.jclass, "jm_getMaxTime_0", AndroidDebug.jvm_getMaxTime_0)

AndroidDebug.jvm_setStartTime_1 <- function(this, startTime) {
        this$startTime <- startTime
}
JR.defineMethod(AndroidDebug.jclass, "jm_setStartTime_1", AndroidDebug.jvm_setStartTime_1)

AndroidDebug.jvm_getStartTime_0 <- function(this) {
        return(this$startTime)
}
JR.defineMethod(AndroidDebug.jclass, "jm_getStartTime_0", AndroidDebug.jvm_getStartTime_0)

AndroidDebug.jvm_setRunning_1 <- function(this, running) {
        this$running <- running
}
JR.defineMethod(AndroidDebug.jclass, "jm_setRunning_1", AndroidDebug.jvm_setRunning_1)

AndroidDebug.jvm_isRunning_0 <- function(this) {
        return(this$running)
}
JR.defineMethod(AndroidDebug.jclass, "jm_isRunning_0", AndroidDebug.jvm_isRunning_0)



