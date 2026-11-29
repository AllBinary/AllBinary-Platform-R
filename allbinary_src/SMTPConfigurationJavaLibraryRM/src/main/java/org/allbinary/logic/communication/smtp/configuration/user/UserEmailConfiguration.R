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
# package org.allbinary.logic.communication.smtp.configuration.user

UserEmailConfiguration.jclass <- JR.newClass("UserEmailConfiguration", function() JObject.jclass, function() list(UserEmailConfigurationInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, userEmailEventsConfigurationInterface = NULL), FALSE)
UserEmailConfiguration.jclinitDone <- FALSE
UserEmailConfiguration.jclinit <- function() {
    if (!UserEmailConfiguration.jclinitDone) {
        UserEmailConfiguration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEmailConfiguration.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

UserEmailConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserEmailConfiguration.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "CONSTRUCTOR"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        JR.send(this, "jm_setUserEmailEventsConfigurationInterface_1", UserEmailEventsConfiguration.jnew_0())
    invisible(this)
}
UserEmailConfiguration.jnew_0 <- function() { this <- JR.newObject(UserEmailConfiguration.jclass); UserEmailConfiguration.jinit_0(this); this }

UserEmailConfiguration.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    UserEmailConfiguration.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "CONSTRUCTOR"), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
        }
        JR.send(this, "jm_setUserEmailEventsConfigurationInterface_1", UserEmailEventsConfiguration.jnew_1(hashMap))
    invisible(this)
}
UserEmailConfiguration.jnew_1 <- function(jp1) { this <- JR.newObject(UserEmailConfiguration.jclass); UserEmailConfiguration.jinit_1(this, jp1); this }

UserEmailConfiguration.jvm_getUserEmailEventsConfigurationInterface_0 <- function(this) {
        return(this$userEmailEventsConfigurationInterface)
}
JR.defineMethod(UserEmailConfiguration.jclass, "jm_getUserEmailEventsConfigurationInterface_0", UserEmailConfiguration.jvm_getUserEmailEventsConfigurationInterface_0)

UserEmailConfiguration.jvm_setUserEmailEventsConfigurationInterface_1 <- function(this, userEmailEventsConfigurationInterface) {
        this$userEmailEventsConfigurationInterface <- userEmailEventsConfigurationInterface
}
JR.defineMethod(UserEmailConfiguration.jclass, "jm_setUserEmailEventsConfigurationInterface_1", UserEmailConfiguration.jvm_setUserEmailEventsConfigurationInterface_1)



