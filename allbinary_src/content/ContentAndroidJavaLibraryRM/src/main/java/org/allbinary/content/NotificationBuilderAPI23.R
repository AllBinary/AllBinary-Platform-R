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

NotificationBuilderAPI23.jclass <- JR.newClass("NotificationBuilderAPI23", function() NotificationBuilder.jclass, function() list(),
    list(), FALSE)
NotificationBuilderAPI23.jclinitDone <- FALSE
NotificationBuilderAPI23.jclinit <- function() {
    if (!NotificationBuilderAPI23.jclinitDone) {
        NotificationBuilderAPI23.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NotificationBuilderAPI23.jfields <- function(this) {
    invisible(NULL)
}
NotificationBuilderAPI23.jinit_0 <- function(this) {
    NotificationBuilder.jinit_0(this)
    NotificationBuilderAPI23.jfields(this)
    invisible(this)
}
NotificationBuilderAPI23.jnew_0 <- function() { this <- JR.newObject(NotificationBuilderAPI23.jclass); NotificationBuilderAPI23.jinit_0(this); this }

NotificationBuilderAPI23.jvm_build_5 <- function(this, context, command, message, integer, pendingIntent) {
        notification <- JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(Builder.jnew_1(context), "jm_setSmallIcon_1", JR.send(integer, "jm_intValue_0")), "jm_setTicker_1", message), "jm_setWhen_1", System.jm_currentTimeMillis_0()), "jm_setContentTitle_1", JR.send(command, "jm_getLabel_0")), "jm_setContentText_1", message), "jm_setContentIntent_1", pendingIntent), "jm_build_0")
        return(notification)
}
JR.defineMethod(NotificationBuilderAPI23.jclass, "jm_build_5", NotificationBuilderAPI23.jvm_build_5)



