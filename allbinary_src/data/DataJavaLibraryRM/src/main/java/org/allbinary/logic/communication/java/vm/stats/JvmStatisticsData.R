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

JvmStatisticsData.jclass <- JR.newClass("JvmStatisticsData", function() JObject.jclass, function() list(),
    list(), FALSE)
JvmStatisticsData.jcell_JVM_STATISTICS <- NULL
JvmStatisticsData.jcell_NAME <- NULL
JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES <- NULL
JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES <- NULL
JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES <- NULL
JvmStatisticsData.jcell_FREE_MEMORY_BYTES <- NULL
JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES <- NULL
JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES <- NULL
JvmStatisticsData.jcell_MAX_MEMORY_BYTES <- NULL
JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES <- NULL
JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES <- NULL
JvmStatisticsData.jcell_NUMBER_OF_THREADS <- NULL
JvmStatisticsData.jclinitDone <- FALSE
JvmStatisticsData.jclinit <- function() {
    if (!JvmStatisticsData.jclinitDone) {
        JvmStatisticsData.jclinitDone <<- TRUE
        JvmStatisticsData.jcell_JVM_STATISTICS <<- "JVM_STATISTICS_"
        JvmStatisticsData.jcell_NAME <<- JR.concat(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()), "NAME")
        JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES <<- JR.concat(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()), "TOTAL_MEMORY_BYTES")
        JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES <<- JR.concat(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()), "TOTAL_MEMORY_KILOBYTES")
        JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES <<- JR.concat(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()), "TOTAL_MEMORY_MEGABYTES")
        JvmStatisticsData.jcell_FREE_MEMORY_BYTES <<- JR.concat(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()), "FREE_MEMORY_BYTES")
        JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES <<- JR.concat(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()), "FREE_MEMORY_KILOBYTES")
        JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES <<- JR.concat(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()), "FREE_MEMORY_MEGABYTES")
        JvmStatisticsData.jcell_MAX_MEMORY_BYTES <<- JR.concat(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()), "MAX_MEMORY_BYTES")
        JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES <<- JR.concat(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()), "MAX_MEMORY_KILOBYTES")
        JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES <<- JR.concat(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()), "MAX_MEMORY_MEGABYTES")
        JvmStatisticsData.jcell_NUMBER_OF_THREADS <<- JR.concat(JR.str(JvmStatisticsData.jstatic_JVM_STATISTICS()), "NUMBER_OF_THREADS")
    }
    invisible(NULL)
}
JvmStatisticsData.jstatic_JVM_STATISTICS <- function() { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_JVM_STATISTICS }
JvmStatisticsData.jsetstatic_JVM_STATISTICS <- function(jvalue) { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_JVM_STATISTICS <<- jvalue; invisible(jvalue) }
JvmStatisticsData.jstatic_NAME <- function() { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_NAME }
JvmStatisticsData.jsetstatic_NAME <- function(jvalue) { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_NAME <<- jvalue; invisible(jvalue) }
JvmStatisticsData.jstatic_TOTAL_MEMORY_BYTES <- function() { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES }
JvmStatisticsData.jsetstatic_TOTAL_MEMORY_BYTES <- function(jvalue) { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_TOTAL_MEMORY_BYTES <<- jvalue; invisible(jvalue) }
JvmStatisticsData.jstatic_TOTAL_MEMORY_KILOBYTES <- function() { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES }
JvmStatisticsData.jsetstatic_TOTAL_MEMORY_KILOBYTES <- function(jvalue) { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_TOTAL_MEMORY_KILOBYTES <<- jvalue; invisible(jvalue) }
JvmStatisticsData.jstatic_TOTAL_MEMORY_MEGABYTES <- function() { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES }
JvmStatisticsData.jsetstatic_TOTAL_MEMORY_MEGABYTES <- function(jvalue) { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_TOTAL_MEMORY_MEGABYTES <<- jvalue; invisible(jvalue) }
JvmStatisticsData.jstatic_FREE_MEMORY_BYTES <- function() { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_FREE_MEMORY_BYTES }
JvmStatisticsData.jsetstatic_FREE_MEMORY_BYTES <- function(jvalue) { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_FREE_MEMORY_BYTES <<- jvalue; invisible(jvalue) }
JvmStatisticsData.jstatic_FREE_MEMORY_KILOBYTES <- function() { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES }
JvmStatisticsData.jsetstatic_FREE_MEMORY_KILOBYTES <- function(jvalue) { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_FREE_MEMORY_KILOBYTES <<- jvalue; invisible(jvalue) }
JvmStatisticsData.jstatic_FREE_MEMORY_MEGABYTES <- function() { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES }
JvmStatisticsData.jsetstatic_FREE_MEMORY_MEGABYTES <- function(jvalue) { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_FREE_MEMORY_MEGABYTES <<- jvalue; invisible(jvalue) }
JvmStatisticsData.jstatic_MAX_MEMORY_BYTES <- function() { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_MAX_MEMORY_BYTES }
JvmStatisticsData.jsetstatic_MAX_MEMORY_BYTES <- function(jvalue) { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_MAX_MEMORY_BYTES <<- jvalue; invisible(jvalue) }
JvmStatisticsData.jstatic_MAX_MEMORY_KILOBYTES <- function() { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES }
JvmStatisticsData.jsetstatic_MAX_MEMORY_KILOBYTES <- function(jvalue) { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_MAX_MEMORY_KILOBYTES <<- jvalue; invisible(jvalue) }
JvmStatisticsData.jstatic_MAX_MEMORY_MEGABYTES <- function() { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES }
JvmStatisticsData.jsetstatic_MAX_MEMORY_MEGABYTES <- function(jvalue) { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_MAX_MEMORY_MEGABYTES <<- jvalue; invisible(jvalue) }
JvmStatisticsData.jstatic_NUMBER_OF_THREADS <- function() { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_NUMBER_OF_THREADS }
JvmStatisticsData.jsetstatic_NUMBER_OF_THREADS <- function(jvalue) { JvmStatisticsData.jclinit(); JvmStatisticsData.jcell_NUMBER_OF_THREADS <<- jvalue; invisible(jvalue) }

JvmStatisticsData.jfields <- function(this) {
    invisible(NULL)
}

JvmStatisticsData.jinit_0 <- function(this) {
        JObject.jinit_0(this)
        JvmStatisticsData.jfields(this)
    invisible(this)
}
JvmStatisticsData.jnew_0 <- function() { this <- JR.newObject(JvmStatisticsData.jclass); JvmStatisticsData.jinit_0(this); this }



