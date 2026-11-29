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
# package org.allbinary.logic.communication.smtp.event.modules.log

LogUserEmailEventListenerModule.jclass <- JR.newClass("LogUserEmailEventListenerModule", function() JObject.jclass, function() list(UserEmailEventListenerInterface.jclass),
    list(logUtil = NULL), FALSE)
LogUserEmailEventListenerModule.jclinitDone <- FALSE
LogUserEmailEventListenerModule.jclinit <- function() {
    if (!LogUserEmailEventListenerModule.jclinitDone) {
        LogUserEmailEventListenerModule.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

LogUserEmailEventListenerModule.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

LogUserEmailEventListenerModule.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    LogUserEmailEventListenerModule.jfields(this)
    invisible(this)
}
LogUserEmailEventListenerModule.jnew_0 <- function() { this <- JR.newObject(LogUserEmailEventListenerModule.jclass); LogUserEmailEventListenerModule.jinit_0(this); this }

LogUserEmailEventListenerModule.jvm_onEmailSendRequest_1 <- function(this, userEmailInfoEvent) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            message <- JR.concat("Logging EmailEvent - Temporary Listener for debugging.\n\n", JR.str(JR.toString(userEmailInfoEvent)))
            JR.send(this$logUtil, "jm_putF_3", message, this, "onEmailSendRequest")
        }
}
JR.defineMethod(LogUserEmailEventListenerModule.jclass, "jm_onEmailSendRequest_1", LogUserEmailEventListenerModule.jvm_onEmailSendRequest_1)



