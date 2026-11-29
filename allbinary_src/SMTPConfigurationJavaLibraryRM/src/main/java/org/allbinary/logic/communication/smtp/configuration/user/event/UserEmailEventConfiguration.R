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
# package org.allbinary.logic.communication.smtp.configuration.user.event

UserEmailEventConfiguration.jclass <- JR.newClass("UserEmailEventConfiguration", function() JObject.jclass, function() list(UserEmailEventConfigurationInterface.jclass),
    list(logUtil = NULL, name = NULL, eventListenerClassPath = NULL), FALSE)
UserEmailEventConfiguration.jclinitDone <- FALSE
UserEmailEventConfiguration.jclinit <- function() {
    if (!UserEmailEventConfiguration.jclinitDone) {
        UserEmailEventConfiguration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEmailEventConfiguration.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

UserEmailEventConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserEmailEventConfiguration.jfields(this)
        JR.send(this, "jm_setName_1", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        JR.send(this, "jm_setEventListenerClassPath_1", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", "New", this, " Constructor")
        }
    invisible(this)
}
UserEmailEventConfiguration.jnew_0 <- function() { this <- JR.newObject(UserEmailEventConfiguration.jclass); UserEmailEventConfiguration.jinit_0(this); this }

UserEmailEventConfiguration.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    UserEmailEventConfiguration.jfields(this)
        JR.send(this, "jm_setName_1", JR.send(hashMap, "jm_get_1", UserEmailEventConfigurationData.jstatic_NAME()))
        JR.send(this, "jm_setEventListenerClassPath_1", JR.send(hashMap, "jm_get_1", UserEmailEventConfigurationData.jstatic_LISTENER_CLASSPATH()))
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Log: ", JR.str(JR.send(this, "jm_log_0"))), this, " Constructor")
        }
    invisible(this)
}
UserEmailEventConfiguration.jnew_1 <- function(jp1) { this <- JR.newObject(UserEmailEventConfiguration.jclass); UserEmailEventConfiguration.jinit_1(this, jp1); this }

UserEmailEventConfiguration.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(UserEmailEventConfiguration.jclass, "jm_getName_0", UserEmailEventConfiguration.jvm_getName_0)

UserEmailEventConfiguration.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(UserEmailEventConfiguration.jclass, "jm_setName_1", UserEmailEventConfiguration.jvm_setName_1)

UserEmailEventConfiguration.jvm_getEventListenerClassPath_0 <- function(this) {
        return(this$eventListenerClassPath)
}
JR.defineMethod(UserEmailEventConfiguration.jclass, "jm_getEventListenerClassPath_0", UserEmailEventConfiguration.jvm_getEventListenerClassPath_0)

UserEmailEventConfiguration.jvm_setEventListenerClassPath_1 <- function(this, eventListenerClassPath) {
        this$eventListenerClassPath <- eventListenerClassPath
}
JR.defineMethod(UserEmailEventConfiguration.jclass, "jm_setEventListenerClassPath_1", UserEmailEventConfiguration.jvm_setEventListenerClassPath_1)

UserEmailEventConfiguration.jvm_log_0 <- function(this) {
        return(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("\nUser Email Event Log Info:", "\nName: ")), JR.str(JR.send(this, "jm_getName_0")))), "\nEventListenerClassPath: ")), JR.str(JR.send(this, "jm_getEventListenerClassPath_0"))))
}
JR.defineMethod(UserEmailEventConfiguration.jclass, "jm_log_0", UserEmailEventConfiguration.jvm_log_0)



