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
    list(logUtil = NULL, notificationManager = NULL, notificationBuilder = NULL), FALSE)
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
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$notificationManager <- JR.send(JR.send(ResourceUtil.jm_getInstance_0(), "jm_getContext_0"), "jm_getSystemService_1", Context.jstatic_NOTIFICATION_SERVICE())
    invisible(NULL)
    invisible(NULL)
}

NotificationUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NotificationUtil.jfields(this)
        SDK_VERSION <- JR.send(AndroidInfoFactory.jm_getInstance_0(), "jm_getVersion_0")
        if (SDK_VERSION > 22) {
            this$notificationBuilder <- NotificationBuilderAPI23.jnew_0()
        } else {
            this$notificationBuilder <- NotificationBuilder.jstatic_NULL_NOTIFICATION_BUILDER()
        }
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
        FLAG_IMMUTABLE <- JR.shl(1, 26)
        SDK_VERSION <- JR.send(AndroidInfoFactory.jm_getInstance_0(), "jm_getVersion_0")
        pendingIntent <- PendingIntent.jm_getActivity_4(context, 0, intent, (if (SDK_VERSION > 22) FLAG_IMMUTABLE else 0))
        if (is.null(this$notificationBuilder)) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "NOT_IMPLEMENTED"))
            return(invisible(NULL))
        }
        JR.send(this$notificationBuilder, "jm_build_5", context, command, message, integer, pendingIntent)
}
JR.defineMethod(NotificationUtil.jclass, "jm_notify_3", NotificationUtil.jvm_notify_3)



