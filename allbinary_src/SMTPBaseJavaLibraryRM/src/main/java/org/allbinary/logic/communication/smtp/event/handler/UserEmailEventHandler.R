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
# package org.allbinary.logic.communication.smtp.event.handler

UserEmailEventHandler.jclass <- JR.newClass("UserEmailEventHandler", function() JObject.jclass, function() list(),
    list(emailVector = NULL, emailInfo = NULL, userEmailEventNameData = NULL), FALSE)
UserEmailEventHandler.jclinitDone <- FALSE
UserEmailEventHandler.jclinit <- function() {
    if (!UserEmailEventHandler.jclinitDone) {
        UserEmailEventHandler.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

UserEmailEventHandler.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

UserEmailEventHandler.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserEmailEventHandler.jfields(this)
        this$emailVector <- BasicArrayListD.jnew_0()
    invisible(this)
}
UserEmailEventHandler.jnew_0 <- function() { this <- JR.newObject(UserEmailEventHandler.jclass); UserEmailEventHandler.jinit_0(this); this }

UserEmailEventHandler.jvm_receiveEmailInfo_2 <- function(this, userEmailEventNameData, emailInfo) {
        this$userEmailEventNameData <- userEmailEventNameData
        this$emailInfo <- emailInfo
        JR.send(this, "jm_fireEmailEvent_0")
}
JR.defineMethod(UserEmailEventHandler.jclass, "jm_receiveEmailInfo_2", UserEmailEventHandler.jvm_receiveEmailInfo_2)

UserEmailEventHandler.jvm_addListener_1 <- function(this, jp1) {
}
JR.defineMethod(UserEmailEventHandler.jclass, "jm_addListener_1", UserEmailEventHandler.jvm_addListener_1)

UserEmailEventHandler.jvm_removeListener_1 <- function(this, emailEventListenerInterface) {
        JR.send(this$emailVector, "jm_remove_1", emailEventListenerInterface)
}
JR.defineMethod(UserEmailEventHandler.jclass, "jm_removeListener_1", UserEmailEventHandler.jvm_removeListener_1)

UserEmailEventHandler.jvm_fireEmailEvent_0 <- function(this) {
        emailEvent <- EmailEvent.jnew_4(this, this$userEmailEventNameData, this$emailInfo, 0)
        size <- JR.send(this$emailVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            emailEventListenerInterface <- JR.send(this$emailVector, "jm_get_1", index)
            JR.send(emailEventListenerInterface, "jm_onEmailSendRequest_1", emailEvent)
                index <- JR.i32(index + 1)
            }
        }
}
JR.defineMethod(UserEmailEventHandler.jclass, "jm_fireEmailEvent_0", UserEmailEventHandler.jvm_fireEmailEvent_0)



