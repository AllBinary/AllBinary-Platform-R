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
# package org.allbinary.logic.communication.smtp.event.modules.event.user

UserEmailEventListenerModule.jclass <- JR.newClass("UserEmailEventListenerModule", function() JObject.jclass, function() list(UserEmailEventListenerInterface.jclass),
    list(logUtil = NULL, userInterface = NULL), FALSE)
UserEmailEventListenerModule.jclinitDone <- FALSE
UserEmailEventListenerModule.jclinit <- function() {
    if (!UserEmailEventListenerModule.jclinitDone) {
        UserEmailEventListenerModule.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEmailEventListenerModule.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

UserEmailEventListenerModule.jinit_1 <- function(this, userInterface) {
    JObject.jinit_0(this)
    UserEmailEventListenerModule.jfields(this)
        this$userInterface <- userInterface
    invisible(this)
}
UserEmailEventListenerModule.jnew_1 <- function(jp1) { this <- JR.newObject(UserEmailEventListenerModule.jclass); UserEmailEventListenerModule.jinit_1(this, jp1); this }

UserEmailEventListenerModule.jvm_onEmailSendFailure_1 <- function(this, emailEvent) {
        to <- JR.send(this$userInterface, "jm_getSecondaryEmail_0")
        email <- BasicEmail.jnew_2(JR.send(emailEvent, "jm_getEmailInfo_0"), to)
        JR.send(EmailQueueFactory.jm_getInstance_0(), "jm_offer_1", JR.send(email, "jm_getEmail_0"))
}
JR.defineMethod(UserEmailEventListenerModule.jclass, "jm_onEmailSendFailure_1", UserEmailEventListenerModule.jvm_onEmailSendFailure_1)

UserEmailEventListenerModule.jvm_onEmailSendRequest_1 <- function(this, emailEvent) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.concat("Add Email To Que For Sending: ", JR.str(JR.toString(emailEvent))), this, "onEmailSendRequest")
        }
        to <- JR.send(this$userInterface, "jm_getMainEmail_0")
        email <- BasicEmail.jnew_2(JR.send(emailEvent, "jm_getEmailInfo_0"), to)
        JR.send(EmailQueueFactory.jm_getInstance_0(), "jm_offer_1", JR.send(email, "jm_getEmail_0"))
}
JR.defineMethod(UserEmailEventListenerModule.jclass, "jm_onEmailSendRequest_1", UserEmailEventListenerModule.jvm_onEmailSendRequest_1)



