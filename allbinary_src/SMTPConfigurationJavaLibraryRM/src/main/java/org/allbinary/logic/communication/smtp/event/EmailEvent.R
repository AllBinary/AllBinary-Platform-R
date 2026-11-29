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
# package org.allbinary.logic.communication.smtp.event

EmailEvent.jclass <- JR.newClass("EmailEvent", function() EventObject.jclass, function() list(),
    list(emailInfo = NULL, userEmailEventNameData = NULL, attempts = 0), FALSE)
EmailEvent.jclinitDone <- FALSE
EmailEvent.jclinit <- function() {
    if (!EmailEvent.jclinitDone) {
        EmailEvent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EmailEvent.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

EmailEvent.jinit_4 <- function(this, emailEventHandler, userEmailEventNameData, emailInfo, attempts) {
        EventObject.jinit_1(this, emailEventHandler)
        EmailEvent.jfields(this)
        this$userEmailEventNameData <- userEmailEventNameData
        this$emailInfo <- emailInfo
    invisible(this)
}
EmailEvent.jnew_4 <- function(jp1, jp2, jp3, jp4) { this <- JR.newObject(EmailEvent.jclass); EmailEvent.jinit_4(this, jp1, jp2, jp3, jp4); this }

EmailEvent.jvm_getEmailInfo_0 <- function(this) {
        return(this$emailInfo)
}
JR.defineMethod(EmailEvent.jclass, "jm_getEmailInfo_0", EmailEvent.jvm_getEmailInfo_0)

EmailEvent.jvm_getAttempts_0 <- function(this) {
        return(this$attempts)
}
JR.defineMethod(EmailEvent.jclass, "jm_getAttempts_0", EmailEvent.jvm_getAttempts_0)

EmailEvent.jvm_setAttempts_1 <- function(this, attempts) {
        this$attempts <- attempts
}
JR.defineMethod(EmailEvent.jclass, "jm_setAttempts_1", EmailEvent.jvm_setAttempts_1)

EmailEvent.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", "EmailEvent Log: \n")
        JR.send(stringBuffer, "jm_append_1", "Event Name: ")
        JR.send(stringBuffer, "jm_append_1", JR.toString(this$userEmailEventNameData))
        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getEmailInfo_0")))
        JR.send(stringBuffer, "jm_append_1", "\nNumber of Attempts: ")
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getAttempts_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(EmailEvent.jclass, "jm_toString_0", EmailEvent.jvm_toString_0)



