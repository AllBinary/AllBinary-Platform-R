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
    list(notificationManager = NULL), FALSE)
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
    this$notificationManager <- JR.send(JR.send(ResourceUtil.jm_getInstance_0(), "jm_getContext_0"), "jm_getSystemService_1", Context.jstatic_NOTIFICATION_SERVICE())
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
        context <- JR.send(ResourceUtil.jm_getInstance_0(), "jm_getContext_0")
        intent <- JR.send(CommandUriAction.jm_getInstance_0(), "jm_getIntent_1", command)
        integer <- JR.send(ResourceUtil.jm_getInstance_0(), "jm_getResourceId_1", resource)
        notification <- Notification.jnew_3(JR.send(integer, "jm_intValue_0"), message, System.jm_currentTimeMillis_0())
        pendingIntent <- PendingIntent.jm_getActivity_4(context, 0, intent, 0)
        JR.send(notification, "jm_setLatestEventInfo_4", context, JR.send(command, "jm_getLabel_0"), message, pendingIntent)
        JR.send(this$notificationManager, "jm_notify_2", JR.send(TsUtil.jm_getInstance_0(), "jm_hashCode_1", command), notification)
}
JR.defineMethod(NotificationUtil.jclass, "jm_notify_3", NotificationUtil.jvm_notify_3)



