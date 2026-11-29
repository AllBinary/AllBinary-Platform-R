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
# package org.allbinary.logic.communication.java.vm.stats

JvmStatistics.jclass <- JR.newClass("JvmStatistics", function() JObject.jclass, function() list(),
    list(runtime = NULL), FALSE)
JvmStatistics.jclinitDone <- FALSE
JvmStatistics.jclinit <- function() {
    if (!JvmStatistics.jclinitDone) {
        JvmStatistics.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

JvmStatistics.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

JvmStatistics.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    JvmStatistics.jfields(this)
        this$runtime <- Runtime.jm_getRuntime_0()
    invisible(this)
}
JvmStatistics.jnew_0 <- function() { this <- JR.newObject(JvmStatistics.jclass); JvmStatistics.jinit_0(this); this }

JvmStatistics.jvm_getFreeMemoryBytes_0 <- function(this) {
        return(JR.send(this$runtime, "jm_freeMemory_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getFreeMemoryBytes_0", JvmStatistics.jvm_getFreeMemoryBytes_0)

JvmStatistics.jvm_getFreeMemoryKilobytes_0 <- function(this) {
        return(JR.ldiv(JR.send(this, "jm_getFreeMemoryBytes_0"), 1024))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getFreeMemoryKilobytes_0", JvmStatistics.jvm_getFreeMemoryKilobytes_0)

JvmStatistics.jvm_getFreeMemoryMegabytes_0 <- function(this) {
        return(JR.ldiv(JR.send(this, "jm_getFreeMemoryKilobytes_0"), 1024))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getFreeMemoryMegabytes_0", JvmStatistics.jvm_getFreeMemoryMegabytes_0)

JvmStatistics.jvm_getMaxMemoryBytes_0 <- function(this) {
        return(JR.send(this$runtime, "jm_maxMemory_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getMaxMemoryBytes_0", JvmStatistics.jvm_getMaxMemoryBytes_0)

JvmStatistics.jvm_getMaxMemoryKilobytes_0 <- function(this) {
        return(JR.ldiv(JR.send(this, "jm_getMaxMemoryBytes_0"), 1024))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getMaxMemoryKilobytes_0", JvmStatistics.jvm_getMaxMemoryKilobytes_0)

JvmStatistics.jvm_getMaxMemoryMegabytes_0 <- function(this) {
        return(JR.ldiv(JR.send(this, "jm_getMaxMemoryKilobytes_0"), 1024))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getMaxMemoryMegabytes_0", JvmStatistics.jvm_getMaxMemoryMegabytes_0)

JvmStatistics.jvm_getTotalMemoryBytes_0 <- function(this) {
        return(JR.send(this$runtime, "jm_totalMemory_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getTotalMemoryBytes_0", JvmStatistics.jvm_getTotalMemoryBytes_0)

JvmStatistics.jvm_getTotalMemoryKilobytes_0 <- function(this) {
        return(JR.ldiv(JR.send(this, "jm_getTotalMemoryBytes_0"), 1024))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getTotalMemoryKilobytes_0", JvmStatistics.jvm_getTotalMemoryKilobytes_0)

JvmStatistics.jvm_getTotalMemoryMegabytes_0 <- function(this) {
        return(JR.ldiv(JR.send(this, "jm_getTotalMemoryKilobytes_0"), 1024))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getTotalMemoryMegabytes_0", JvmStatistics.jvm_getTotalMemoryMegabytes_0)

JvmStatistics.jvm_getFreeMemoryBytesLong_0 <- function(this) {
        return(JR.send(this, "jm_getFreeMemoryBytes_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getFreeMemoryBytesLong_0", JvmStatistics.jvm_getFreeMemoryBytesLong_0)

JvmStatistics.jvm_getFreeMemoryKilobytesLong_0 <- function(this) {
        return(JR.send(this, "jm_getFreeMemoryKilobytes_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getFreeMemoryKilobytesLong_0", JvmStatistics.jvm_getFreeMemoryKilobytesLong_0)

JvmStatistics.jvm_getFreeMemoryMegabytesLong_0 <- function(this) {
        return(JR.send(this, "jm_getFreeMemoryMegabytes_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getFreeMemoryMegabytesLong_0", JvmStatistics.jvm_getFreeMemoryMegabytesLong_0)

JvmStatistics.jvm_getMaxMemoryBytesLong_0 <- function(this) {
        return(JR.send(this, "jm_getMaxMemoryBytes_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getMaxMemoryBytesLong_0", JvmStatistics.jvm_getMaxMemoryBytesLong_0)

JvmStatistics.jvm_getMaxMemoryKilobytesLong_0 <- function(this) {
        return(JR.send(this, "jm_getMaxMemoryKilobytes_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getMaxMemoryKilobytesLong_0", JvmStatistics.jvm_getMaxMemoryKilobytesLong_0)

JvmStatistics.jvm_getMaxMemoryMegabytesLong_0 <- function(this) {
        return(JR.send(this, "jm_getMaxMemoryMegabytes_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getMaxMemoryMegabytesLong_0", JvmStatistics.jvm_getMaxMemoryMegabytesLong_0)

JvmStatistics.jvm_getTotalMemoryBytesLong_0 <- function(this) {
        return(JR.send(this, "jm_getTotalMemoryBytes_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getTotalMemoryBytesLong_0", JvmStatistics.jvm_getTotalMemoryBytesLong_0)

JvmStatistics.jvm_getTotalMemoryKilobytesLong_0 <- function(this) {
        return(JR.send(this, "jm_getTotalMemoryKilobytes_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getTotalMemoryKilobytesLong_0", JvmStatistics.jvm_getTotalMemoryKilobytesLong_0)

JvmStatistics.jvm_getTotalMemoryMegabytesLong_0 <- function(this) {
        return(JR.send(this, "jm_getTotalMemoryMegabytes_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getTotalMemoryMegabytesLong_0", JvmStatistics.jvm_getTotalMemoryMegabytesLong_0)

JvmStatistics.jvm_getFreeMemoryBytesString_0 <- function(this) {
        return(JR.toString(JR.send(this, "jm_getFreeMemoryBytesLong_0")))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getFreeMemoryBytesString_0", JvmStatistics.jvm_getFreeMemoryBytesString_0)

JvmStatistics.jvm_getFreeMemoryKilobytesString_0 <- function(this) {
        return(JR.toString(JR.send(this, "jm_getFreeMemoryKilobytesLong_0")))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getFreeMemoryKilobytesString_0", JvmStatistics.jvm_getFreeMemoryKilobytesString_0)

JvmStatistics.jvm_getFreeMemoryMegabytesString_0 <- function(this) {
        return(JR.toString(JR.send(this, "jm_getFreeMemoryMegabytesLong_0")))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getFreeMemoryMegabytesString_0", JvmStatistics.jvm_getFreeMemoryMegabytesString_0)

JvmStatistics.jvm_getMaxMemoryBytesString_0 <- function(this) {
        return(JR.toString(JR.send(this, "jm_getMaxMemoryBytesLong_0")))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getMaxMemoryBytesString_0", JvmStatistics.jvm_getMaxMemoryBytesString_0)

JvmStatistics.jvm_getMaxMemoryKilobytesString_0 <- function(this) {
        return(JR.toString(JR.send(this, "jm_getMaxMemoryKilobytesLong_0")))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getMaxMemoryKilobytesString_0", JvmStatistics.jvm_getMaxMemoryKilobytesString_0)

JvmStatistics.jvm_getMaxMemoryMegabytesString_0 <- function(this) {
        return(JR.toString(JR.send(this, "jm_getMaxMemoryMegabytesLong_0")))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getMaxMemoryMegabytesString_0", JvmStatistics.jvm_getMaxMemoryMegabytesString_0)

JvmStatistics.jvm_getTotalMemoryBytesString_0 <- function(this) {
        return(JR.toString(JR.send(this, "jm_getTotalMemoryBytesLong_0")))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getTotalMemoryBytesString_0", JvmStatistics.jvm_getTotalMemoryBytesString_0)

JvmStatistics.jvm_getTotalMemoryKilobytesString_0 <- function(this) {
        return(JR.toString(JR.send(this, "jm_getTotalMemoryKilobytesLong_0")))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getTotalMemoryKilobytesString_0", JvmStatistics.jvm_getTotalMemoryKilobytesString_0)

JvmStatistics.jvm_getTotalMemoryMegabytesString_0 <- function(this) {
        return(JR.toString(JR.send(this, "jm_getTotalMemoryMegabytesLong_0")))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getTotalMemoryMegabytesString_0", JvmStatistics.jvm_getTotalMemoryMegabytesString_0)

JvmStatistics.jvm_getNumberOfThreads_0 <- function(this) {
        return(Thread.jm_activeCount_0())
}
JR.defineMethod(JvmStatistics.jclass, "jm_getNumberOfThreads_0", JvmStatistics.jvm_getNumberOfThreads_0)

JvmStatistics.jvm_getNumberOfThreadsLong_0 <- function(this) {
        return(JR.send(this, "jm_getNumberOfThreads_0"))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getNumberOfThreadsLong_0", JvmStatistics.jvm_getNumberOfThreadsLong_0)

JvmStatistics.jvm_getNumberOfThreadsString_0 <- function(this) {
        return(JR.toString(JR.send(this, "jm_getNumberOfThreadsLong_0")))
}
JR.defineMethod(JvmStatistics.jclass, "jm_getNumberOfThreadsString_0", JvmStatistics.jvm_getNumberOfThreadsString_0)

JvmStatistics.jvm_collectGarbage_0 <- function(this) {
        JR.send(this$runtime, "jm_gc_0")
}
JR.defineMethod(JvmStatistics.jclass, "jm_collectGarbage_0", JvmStatistics.jvm_collectGarbage_0)



