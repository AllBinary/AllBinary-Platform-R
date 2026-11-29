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
# package org.allbinary.logic.communication.smtp.email

NewPasswordEmail.jclass <- JR.newClass("NewPasswordEmail", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, abeClientInformation = NULL, userInterface = NULL, newPassword = NULL), FALSE)
NewPasswordEmail.jclinitDone <- FALSE
NewPasswordEmail.jclinit <- function() {
    if (!NewPasswordEmail.jclinitDone) {
        NewPasswordEmail.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NewPasswordEmail.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

NewPasswordEmail.jinit_3 <- function(this, abeClientInformation, userInterface, newPassword) {
    JObject.jinit_0(this)
    NewPasswordEmail.jfields(this)
        this$abeClientInformation <- abeClientInformation
        this$userInterface <- userInterface
        this$newPassword <- newPassword
    invisible(this)
}
NewPasswordEmail.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(NewPasswordEmail.jclass); NewPasswordEmail.jinit_3(this, jp1, jp2, jp3); this }

NewPasswordEmail.jvm_process_0 <- function(this) {
        JR.send(this, "jm_notifyStoreAdmin_0")
        JR.send(this, "jm_notifyUser_0")
}
JR.defineMethod(NewPasswordEmail.jclass, "jm_process_0", NewPasswordEmail.jvm_process_0)

NewPasswordEmail.jvm_notifyStoreAdmin_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", "notifyStoreAdmin", this, "notifyStoreAdmin")
            }
            emailSubject <- JR.concat("New Password For User: ", JR.str(JR.send(this$userInterface, "jm_getUserName_0")))
            emailBody <- JR.concat("New Password: ", JR.str(this$newPassword))
            basicEmailInfo <- AdminEmailInfo.jnew_2(emailSubject, emailBody)
            emailInfo <- EmailInfo.jnew_1(basicEmailInfo)
            adminUserEmailEventHandler <- JR.send(AdminUserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, UserEmailEventNameData.jstatic_NEWPASSWORD())
            JR.send(adminUserEmailEventHandler, "jm_receiveEmailInfo_2", UserEmailEventNameData.jstatic_NEWPASSWORD(), emailInfo)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "emailAdmin", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(NewPasswordEmail.jclass, "jm_notifyStoreAdmin_0", NewPasswordEmail.jvm_notifyStoreAdmin_0)

NewPasswordEmail.jvm_notifyUser_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", "Email User", this, "notifyUser()")
            }
            subject <- "New Password"
            body <- JR.concat("New Password: ", JR.str(this$newPassword))
            basicEmailInfo <- AdminEmailInfo.jnew_2(subject, body)
            emailInfo <- EmailInfo.jnew_1(basicEmailInfo)
            userEmailEventHandler <- JR.send(UserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, UserEmailEventNameData.jstatic_NEWPASSWORD(), this$userInterface)
            JR.send(userEmailEventHandler, "jm_receiveEmailInfo_2", UserEmailEventNameData.jstatic_NEWPASSWORD(), emailInfo)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "notifyUser", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(NewPasswordEmail.jclass, "jm_notifyUser_0", NewPasswordEmail.jvm_notifyUser_0)



