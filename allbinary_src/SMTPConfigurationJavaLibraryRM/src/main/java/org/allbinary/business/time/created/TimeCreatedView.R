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
# package org.allbinary.business.time.created

TimeCreatedView.jclass <- JR.newClass("TimeCreatedView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(timeCreated = NULL), FALSE)
TimeCreatedView.jclinitDone <- FALSE
TimeCreatedView.jclinit <- function() {
    if (!TimeCreatedView.jclinitDone) {
        TimeCreatedView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

TimeCreatedView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

TimeCreatedView.jinit_1 <- function(this, jp1) {
    invisible(this)
}
TimeCreatedView.jnew_1 <- function(jp1) { this <- JR.newObject(TimeCreatedView.jclass); TimeCreatedView.jinit_1(this, jp1); this }

TimeCreatedView.jvm_toXmlNode_1 <- function(this, document) {
        return(ModDomHelper.jm_createTextNode_3(document, JR.get(EntryData.jm_getInstance_0(), "TIMECREATED"), JR.toString(JR.send(this, "jm_getTimeCreated_0"))))
}
JR.defineMethod(TimeCreatedView.jclass, "jm_toXmlNode_1", TimeCreatedView.jvm_toXmlNode_1)

TimeCreatedView.jvm_getTimeCreated_0 <- function(this) {
        return(this$timeCreated)
}
JR.defineMethod(TimeCreatedView.jclass, "jm_getTimeCreated_0", TimeCreatedView.jvm_getTimeCreated_0)

TimeCreatedView.jvm_setTimeCreated_1 <- function(this, timeCreated) {
        this$timeCreated <- timeCreated
}
JR.defineMethod(TimeCreatedView.jclass, "jm_setTimeCreated_1", TimeCreatedView.jvm_setTimeCreated_1)



