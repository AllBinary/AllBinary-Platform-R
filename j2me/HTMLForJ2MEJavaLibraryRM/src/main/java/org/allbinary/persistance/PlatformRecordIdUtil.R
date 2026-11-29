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
# package org.allbinary.persistance

PlatformRecordIdUtil.jclass <- JR.newClass("PlatformRecordIdUtil", function() JObject.jclass, function() list(),
    list(PLATFORM_SHORT_NAME = NULL), FALSE)
PlatformRecordIdUtil.jcell_instance <- NULL
PlatformRecordIdUtil.jclinitDone <- FALSE
PlatformRecordIdUtil.jclinit <- function() {
    if (!PlatformRecordIdUtil.jclinitDone) {
        PlatformRecordIdUtil.jclinitDone <<- TRUE
        PlatformRecordIdUtil.jcell_instance <<- PlatformRecordIdUtil.jnew_0()
    }
    invisible(NULL)
}
PlatformRecordIdUtil.jstatic_instance <- function() { PlatformRecordIdUtil.jclinit(); PlatformRecordIdUtil.jcell_instance }
PlatformRecordIdUtil.jsetstatic_instance <- function(jvalue) { PlatformRecordIdUtil.jclinit(); PlatformRecordIdUtil.jcell_instance <<- jvalue; invisible(jvalue) }

PlatformRecordIdUtil.jfields <- function(this) {
    this$PLATFORM_SHORT_NAME <- "HTML"
    invisible(NULL)
}
PlatformRecordIdUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PlatformRecordIdUtil.jfields(this)
    invisible(this)
}
PlatformRecordIdUtil.jnew_0 <- function() { this <- JR.newObject(PlatformRecordIdUtil.jclass); PlatformRecordIdUtil.jinit_0(this); this }

PlatformRecordIdUtil.jm_getInstance_0 <- function() {
        return(PlatformRecordIdUtil.jstatic_instance())
}

PlatformRecordIdUtil.jvm_getRecordId_2 <- function(this, abeClientInformation, baseRecordId) {
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", JR.send(abeClientInformation, "jm_toShortString_0")), "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "UNDERSCORE")), "jm_append_1", this$PLATFORM_SHORT_NAME), "jm_append_1", baseRecordId)))
}
JR.defineMethod(PlatformRecordIdUtil.jclass, "jm_getRecordId_2", PlatformRecordIdUtil.jvm_getRecordId_2)



