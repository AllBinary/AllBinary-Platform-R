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
# package org.allbinary.time

#ActualPlatform
TimeStampUtil.jclass <- JR.newClass("TimeStampUtil", function() JObject.jclass, function() list(),
    list(simpleDataFormat = NULL), FALSE)
TimeStampUtil.jcell_instance <- NULL
TimeStampUtil.jclinitDone <- FALSE
TimeStampUtil.jclinit <- function() {
    if (!TimeStampUtil.jclinitDone) {
        TimeStampUtil.jclinitDone <<- TRUE
        TimeStampUtil.jcell_instance <<- TimeStampUtil.jnew_0()
    }
    invisible(NULL)
}
TimeStampUtil.jstatic_instance <- function() { TimeStampUtil.jclinit(); TimeStampUtil.jcell_instance }
TimeStampUtil.jsetstatic_instance <- function(jvalue) { TimeStampUtil.jclinit(); TimeStampUtil.jcell_instance <<- jvalue; invisible(jvalue) }

TimeStampUtil.jfields <- function(this) {
    this$simpleDataFormat <- SimpleDateFormat.jnew_1("yyyy-MM-dd HH:mm:ss.SSS")
    invisible(NULL)
}

TimeStampUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TimeStampUtil.jfields(this)
    invisible(this)
}
TimeStampUtil.jnew_0 <- function() { this <- JR.newObject(TimeStampUtil.jclass); TimeStampUtil.jinit_0(this); this }

TimeStampUtil.jm_getInstance_0 <- function() {
        return(TimeStampUtil.jstatic_instance())
}

TimeStampUtil.jvm_getAsString_0 <- function(this) {
        calendar <- Calendar.jm_getInstance_0()
        date <- JR.send(calendar, "jm_getTime_0")
        return(JR.send(this$simpleDataFormat, "jm_format_1", date))
}
JR.defineMethod(TimeStampUtil.jclass, "jm_getAsString_0", TimeStampUtil.jvm_getAsString_0)



