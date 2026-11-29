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

JvmStatisticsMapping.jclass <- JR.newClass("JvmStatisticsMapping", function() JvmStatistics.jclass, function() list(TableMappingInterface.jclass),
    list(), FALSE)
JvmStatisticsMapping.jclinitDone <- FALSE
JvmStatisticsMapping.jclinit <- function() {
    if (!JvmStatisticsMapping.jclinitDone) {
        JvmStatisticsMapping.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

JvmStatisticsMapping.jfields <- function(this) {
    invisible(NULL)
}

JvmStatisticsMapping.jinit_0 <- function(this) {
        JvmStatistics.jinit_0(this)
        JvmStatisticsMapping.jfields(this)
    invisible(this)
}
JvmStatisticsMapping.jnew_0 <- function() { this <- JR.newObject(JvmStatisticsMapping.jclass); JvmStatisticsMapping.jinit_0(this); this }

JvmStatisticsMapping.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JvmStatisticsData.jstatic_FREE_MEMORY_BYTES(), JR.send(this, "jm_getFreeMemoryBytesString_0"))
        JR.send(hashMap, "jm_put_2", JvmStatisticsData.jstatic_FREE_MEMORY_KILOBYTES(), JR.send(this, "jm_getFreeMemoryKilobytesString_0"))
        JR.send(hashMap, "jm_put_2", JvmStatisticsData.jstatic_FREE_MEMORY_MEGABYTES(), JR.send(this, "jm_getFreeMemoryMegabytesString_0"))
        JR.send(hashMap, "jm_put_2", JvmStatisticsData.jstatic_MAX_MEMORY_BYTES(), JR.send(this, "jm_getMaxMemoryBytesString_0"))
        JR.send(hashMap, "jm_put_2", JvmStatisticsData.jstatic_MAX_MEMORY_KILOBYTES(), JR.send(this, "jm_getMaxMemoryKilobytesString_0"))
        JR.send(hashMap, "jm_put_2", JvmStatisticsData.jstatic_MAX_MEMORY_MEGABYTES(), JR.send(this, "jm_getMaxMemoryMegabytesString_0"))
        JR.send(hashMap, "jm_put_2", JvmStatisticsData.jstatic_NUMBER_OF_THREADS(), JR.send(this, "jm_getNumberOfThreadsString_0"))
        JR.send(hashMap, "jm_put_2", JvmStatisticsData.jstatic_TOTAL_MEMORY_BYTES(), JR.send(this, "jm_getTotalMemoryBytesString_0"))
        JR.send(hashMap, "jm_put_2", JvmStatisticsData.jstatic_TOTAL_MEMORY_KILOBYTES(), JR.send(this, "jm_getTotalMemoryKilobytesString_0"))
        JR.send(hashMap, "jm_put_2", JvmStatisticsData.jstatic_TOTAL_MEMORY_MEGABYTES(), JR.send(this, "jm_getTotalMemoryMegabytesString_0"))
        return(hashMap)
}
JR.defineMethod(JvmStatisticsMapping.jclass, "jm_toHashMap_0", JvmStatisticsMapping.jvm_toHashMap_0)

JvmStatisticsMapping.jvm_getKey_0 <- function(this) {
        return(JvmStatisticsData.jstatic_NAME())
}
JR.defineMethod(JvmStatisticsMapping.jclass, "jm_getKey_0", JvmStatisticsMapping.jvm_getKey_0)

JvmStatisticsMapping.jvm_toVector_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getFreeMemoryBytesString_0"))
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getFreeMemoryKilobytesString_0"))
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getFreeMemoryMegabytesString_0"))
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getMaxMemoryBytesString_0"))
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getMaxMemoryKilobytesString_0"))
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getMaxMemoryMegabytesString_0"))
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getNumberOfThreadsString_0"))
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getTotalMemoryBytesString_0"))
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getTotalMemoryKilobytesString_0"))
        JR.send(vector, "jm_add_1", JR.send(this, "jm_getTotalMemoryMegabytesString_0"))
        return(vector)
}
JR.defineMethod(JvmStatisticsMapping.jclass, "jm_toVector_0", JvmStatisticsMapping.jvm_toVector_0)



