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
# package org.allbinary.business.time.modified

TimeLastModifiedView.jclass <- JR.newClass("TimeLastModifiedView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(timeLastModified = NULL), FALSE)
TimeLastModifiedView.jclinitDone <- FALSE
TimeLastModifiedView.jclinit <- function() {
    if (!TimeLastModifiedView.jclinitDone) {
        TimeLastModifiedView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TimeLastModifiedView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

TimeLastModifiedView.jinit_1 <- function(this, jp1) {
    invisible(this)
}
TimeLastModifiedView.jnew_1 <- function(jp1) { this <- JR.newObject(TimeLastModifiedView.jclass); TimeLastModifiedView.jinit_1(this, jp1); this }

TimeLastModifiedView.jvm_toXmlNode_1 <- function(this, document) {
        return(ModDomHelper.jm_createTextNode_3(document, JR.get(EntryData.jm_getInstance_0(), "TIMECREATED"), JR.toString(JR.send(this, "jm_getTimeLastModified_0"))))
}
JR.defineMethod(TimeLastModifiedView.jclass, "jm_toXmlNode_1", TimeLastModifiedView.jvm_toXmlNode_1)

TimeLastModifiedView.jvm_getTimeLastModified_0 <- function(this) {
        return(this$timeLastModified)
}
JR.defineMethod(TimeLastModifiedView.jclass, "jm_getTimeLastModified_0", TimeLastModifiedView.jvm_getTimeLastModified_0)

TimeLastModifiedView.jvm_setTimeLastModified_1 <- function(this, timeLastModified) {
        this$timeLastModified <- timeLastModified
}
JR.defineMethod(TimeLastModifiedView.jclass, "jm_setTimeLastModified_1", TimeLastModifiedView.jvm_setTimeLastModified_1)



