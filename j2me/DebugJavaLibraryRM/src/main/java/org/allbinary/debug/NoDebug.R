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

NoDebug.jclass <- JR.newClass("NoDebug", function() JObject.jclass, function() list(DebugInterface.jclass),
    list(), FALSE)
NoDebug.jcell_SINGLETON <- NULL
NoDebug.jclinitDone <- FALSE
NoDebug.jclinit <- function() {
    if (!NoDebug.jclinitDone) {
        NoDebug.jclinitDone <<- TRUE
        NoDebug.jcell_SINGLETON <<- NoDebug.jnew_0()
    }
    invisible(NULL)
}
NoDebug.jstatic_SINGLETON <- function() { NoDebug.jclinit(); NoDebug.jcell_SINGLETON }
NoDebug.jsetstatic_SINGLETON <- function(jvalue) { NoDebug.jclinit(); NoDebug.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NoDebug.jfields <- function(this) {
    invisible(NULL)
}
NoDebug.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NoDebug.jfields(this)
    invisible(this)
}
NoDebug.jnew_0 <- function() { this <- JR.newObject(NoDebug.jclass); NoDebug.jinit_0(this); this }

NoDebug.jm_getInstance_0 <- function() {
        return(NoDebug.jstatic_SINGLETON())
}

NoDebug.jvm_start_0 <- function(this) {
}
JR.defineMethod(NoDebug.jclass, "jm_start_0", NoDebug.jvm_start_0)

NoDebug.jvm_stop_0 <- function(this) {
}
JR.defineMethod(NoDebug.jclass, "jm_stop_0", NoDebug.jvm_stop_0)

NoDebug.jvm_getMaxTime_0 <- function(this) {
        return(10000)
}
JR.defineMethod(NoDebug.jclass, "jm_getMaxTime_0", NoDebug.jvm_getMaxTime_0)

NoDebug.jvm_getStartTime_0 <- function(this) {
        return(0)
}
JR.defineMethod(NoDebug.jclass, "jm_getStartTime_0", NoDebug.jvm_getStartTime_0)

NoDebug.jvm_isRunning_0 <- function(this) {
        return(FALSE)
}
JR.defineMethod(NoDebug.jclass, "jm_isRunning_0", NoDebug.jvm_isRunning_0)



