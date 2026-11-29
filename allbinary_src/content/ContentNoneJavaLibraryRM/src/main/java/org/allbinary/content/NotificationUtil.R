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
# package org.allbinary.content

NotificationUtil.jclass <- JR.newClass("NotificationUtil", function() JObject.jclass, function() list(),
    list(), FALSE)
NotificationUtil.jcell_SINGLETON <- NULL
NotificationUtil.jclinitDone <- FALSE
NotificationUtil.jclinit <- function() {
    if (!NotificationUtil.jclinitDone) {
        NotificationUtil.jclinitDone <<- TRUE
        NotificationUtil.jcell_SINGLETON <<- NotificationUtil.jnew_0()
    }
    invisible(NULL)
}
NotificationUtil.jstatic_SINGLETON <- function() { NotificationUtil.jclinit(); NotificationUtil.jcell_SINGLETON }
NotificationUtil.jsetstatic_SINGLETON <- function(jvalue) { NotificationUtil.jclinit(); NotificationUtil.jcell_SINGLETON <<- jvalue; invisible(jvalue) }

NotificationUtil.jfields <- function(this) {
    invisible(NULL)
}
NotificationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NotificationUtil.jfields(this)
    invisible(this)
}
NotificationUtil.jnew_0 <- function() { this <- JR.newObject(NotificationUtil.jclass); NotificationUtil.jinit_0(this); this }

NotificationUtil.jm_getInstance_0 <- function() {
        return(NotificationUtil.jstatic_SINGLETON())
}

NotificationUtil.jvm_notify_3 <- function(this, command, resource, message) {
}
JR.defineMethod(NotificationUtil.jclass, "jm_notify_3", NotificationUtil.jvm_notify_3)



