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

UserEmailEventsConfiguration.jclass <- JR.newClass("UserEmailEventsConfiguration", function() JObject.jclass, function() list(UserEmailEventsConfigurationInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, emailEventHashMap = NULL), FALSE)
UserEmailEventsConfiguration.jclinitDone <- FALSE
UserEmailEventsConfiguration.jclinit <- function() {
    if (!UserEmailEventsConfiguration.jclinitDone) {
        UserEmailEventsConfiguration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEmailEventsConfiguration.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

UserEmailEventsConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserEmailEventsConfiguration.jfields(this)
        JR.send(this, "jm_init_0")
    invisible(this)
}
UserEmailEventsConfiguration.jnew_0 <- function() { this <- JR.newObject(UserEmailEventsConfiguration.jclass); UserEmailEventsConfiguration.jinit_0(this); this }

UserEmailEventsConfiguration.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    UserEmailEventsConfiguration.jfields(this)
        JR.send(this, "jm_init_0")
    invisible(this)
}
UserEmailEventsConfiguration.jnew_1 <- function(jp1) { this <- JR.newObject(UserEmailEventsConfiguration.jclass); UserEmailEventsConfiguration.jinit_1(this, jp1); this }

UserEmailEventsConfiguration.jvm_init_0 <- function(this) {
        this$emailEventHashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "CONSTRUCTOR"), this, " Constructor")
        }
}
JR.defineMethod(UserEmailEventsConfiguration.jclass, "jm_init_0", UserEmailEventsConfiguration.jvm_init_0)

UserEmailEventsConfiguration.jvm_getEventConfigurationHashMap_0 <- function(this) {
        return(this$emailEventHashMap)
}
JR.defineMethod(UserEmailEventsConfiguration.jclass, "jm_getEventConfigurationHashMap_0", UserEmailEventsConfiguration.jvm_getEventConfigurationHashMap_0)

UserEmailEventsConfiguration.jvm_addUserEmailEventConfiguration_1 <- function(this, userEmailEventConfigurationInterface) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Adding: ", JR.str(JR.send(userEmailEventConfigurationInterface, "jm_log_0"))), this, "addUserEmailEventConfiguration")
        }
        JR.send(this$emailEventHashMap, "jm_put_2", JR.send(userEmailEventConfigurationInterface, "jm_getName_0"), userEmailEventConfigurationInterface)
}
JR.defineMethod(UserEmailEventsConfiguration.jclass, "jm_addUserEmailEventConfiguration_1", UserEmailEventsConfiguration.jvm_addUserEmailEventConfiguration_1)

UserEmailEventsConfiguration.jvm_getEventListener_3 <- function(this, abeClientInformation, userEmailEventNameData, userInterface) {
        userEmailEventConfigurationInterface <- JR.send(this$emailEventHashMap, "jm_get_1", JR.toString(userEmailEventNameData))
        return(UserEmailEventListenerFactory.jm_getInstance_3(abeClientInformation, userEmailEventConfigurationInterface, userInterface))
}
JR.defineMethod(UserEmailEventsConfiguration.jclass, "jm_getEventListener_3", UserEmailEventsConfiguration.jvm_getEventListener_3)



