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
# package org.allbinary.business.time

TimeData.jclass <- JR.newClass("TimeData", function() JObject.jclass, function() list(),
    list(NAME = NULL, START = NULL, END = NULL), FALSE)
TimeData.jcell_instance <- NULL
TimeData.jclinitDone <- FALSE
TimeData.jclinit <- function() {
    if (!TimeData.jclinitDone) {
        TimeData.jclinitDone <<- TRUE
        TimeData.jcell_instance <<- TimeData.jnew_0()
    }
    invisible(NULL)
}
TimeData.jstatic_instance <- function() { TimeData.jclinit(); TimeData.jcell_instance }
TimeData.jsetstatic_instance <- function(jvalue) { TimeData.jclinit(); TimeData.jcell_instance <<- jvalue; invisible(jvalue) }

TimeData.jfields <- function(this) {
    this$NAME <- "TIME_NAME"
    this$START <- "TIME_START"
    this$END <- "TIME_END"
    invisible(NULL)
}

TimeData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TimeData.jfields(this)
    invisible(this)
}
TimeData.jnew_0 <- function() { this <- JR.newObject(TimeData.jclass); TimeData.jinit_0(this); this }

TimeData.jm_getInstance_0 <- function() {
        return(TimeData.jstatic_instance())
}



