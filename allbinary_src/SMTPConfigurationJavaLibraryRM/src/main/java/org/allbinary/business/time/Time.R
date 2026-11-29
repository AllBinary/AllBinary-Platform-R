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

Time.jclass <- JR.newClass("Time", function() JObject.jclass, function() list(),
    list(timeLong = NULL), FALSE)
Time.jclinitDone <- FALSE
Time.jclinit <- function() {
    if (!Time.jclinitDone) {
        Time.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Time.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

Time.jinit_1 <- function(this, jp1) {
    invisible(this)
}
Time.jnew_1 <- function(jp1) { this <- JR.newObject(Time.jclass); Time.jinit_1(this, jp1); this }

Time.jvm_getLong_0 <- function(this) {
        return(this$timeLong)
}
JR.defineMethod(Time.jclass, "jm_getLong_0", Time.jvm_getLong_0)

Time.jvm_getlong_0 <- function(this) {
        return(JR.send(this$timeLong, "jm_longValue_0"))
}
JR.defineMethod(Time.jclass, "jm_getlong_0", Time.jvm_getlong_0)

Time.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(this, "jm_getLong_0")))
}
JR.defineMethod(Time.jclass, "jm_toString_0", Time.jvm_toString_0)



