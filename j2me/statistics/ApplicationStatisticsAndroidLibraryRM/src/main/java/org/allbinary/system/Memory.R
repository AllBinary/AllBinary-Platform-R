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
# package org.allbinary.system

#ActualPlatform
Memory.jclass <- JR.newClass("Memory", function() JObject.jclass, function() list(),
    list(), FALSE)
Memory.jclinitDone <- FALSE
Memory.jclinit <- function() {
    if (!Memory.jclinitDone) {
        Memory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Memory.jfields <- function(this) {
    invisible(NULL)
}
Memory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Memory.jfields(this)
    invisible(this)
}
Memory.jnew_0 <- function() { this <- JR.newObject(Memory.jclass); Memory.jinit_0(this); this }

Memory.jm_getInfo_0 <- function() {
        stringBuffer <- StringMaker.jnew_0()
        maxUtilizedMemoryAvailable <- JR.send(Runtime.jm_getRuntime_0(), "jm_maxMemory_0")
        memoryUsed <- JR.send(Runtime.jm_getRuntime_0(), "jm_totalMemory_0")
        JR.send(stringBuffer, "jm_append_1", "APK Memory: Available: ")
        JR.send(stringBuffer, "jm_appendlong_1", maxUtilizedMemoryAvailable)
        JR.send(stringBuffer, "jm_append_1", "/")
        JR.send(stringBuffer, "jm_appendlong_1", JR.send(Runtime.jm_getRuntime_0(), "jm_maxMemory_0"))
        JR.send(stringBuffer, "jm_append_1", " Used: ")
        JR.send(stringBuffer, "jm_appendlong_1", memoryUsed)
        JR.send(stringBuffer, "jm_append_1", " Free: ")
        JR.send(stringBuffer, "jm_appendlong_1", JR.i64(maxUtilizedMemoryAvailable - memoryUsed))
        JR.send(stringBuffer, "jm_append_1", "/")
        JR.send(stringBuffer, "jm_appendlong_1", JR.i64(JR.send(Runtime.jm_getRuntime_0(), "jm_maxMemory_0") - memoryUsed))
        return(JR.toString(stringBuffer))
}



