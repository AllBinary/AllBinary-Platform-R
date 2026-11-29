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

NotificationBuilder.jclass <- JR.newClass("NotificationBuilder", function() JObject.jclass, function() list(),
    list(), FALSE)
NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER <- NULL
NotificationBuilder.jclinitDone <- FALSE
NotificationBuilder.jclinit <- function() {
    if (!NotificationBuilder.jclinitDone) {
        NotificationBuilder.jclinitDone <<- TRUE
        NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER <<- NotificationBuilder.jnew_0()
    }
    invisible(NULL)
}
NotificationBuilder.jstatic_NULL_NOTIFICATION_BUILDER <- function() { NotificationBuilder.jclinit(); NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER }
NotificationBuilder.jsetstatic_NULL_NOTIFICATION_BUILDER <- function(jvalue) { NotificationBuilder.jclinit(); NotificationBuilder.jcell_NULL_NOTIFICATION_BUILDER <<- jvalue; invisible(jvalue) }

NotificationBuilder.jfields <- function(this) {
    invisible(NULL)
}
NotificationBuilder.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NotificationBuilder.jfields(this)
    invisible(this)
}
NotificationBuilder.jnew_0 <- function() { this <- JR.newObject(NotificationBuilder.jclass); NotificationBuilder.jinit_0(this); this }

NotificationBuilder.jvm_build_5 <- function(this, context, command, message, integer, pendingIntent) {
        return(NullParcelable.jstatic_NULL_PARCELABLE())
}
JR.defineMethod(NotificationBuilder.jclass, "jm_build_5", NotificationBuilder.jvm_build_5)



