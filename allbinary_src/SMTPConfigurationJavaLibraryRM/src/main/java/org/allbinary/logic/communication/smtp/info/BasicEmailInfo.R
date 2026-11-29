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
# package org.allbinary.logic.communication.smtp.info

BasicEmailInfo.jclass <- JR.newClass("BasicEmailInfo", function() JObject.jclass, function() list(),
    list(logUtil = NULL, subject = NULL, textBody = NULL, emailServerConfigurationInterface = NULL), FALSE)
BasicEmailInfo.jclinitDone <- FALSE
BasicEmailInfo.jclinit <- function() {
    if (!BasicEmailInfo.jclinitDone) {
        BasicEmailInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicEmailInfo.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicEmailInfo.jinit_2 <- function(this, subject, textBody) {
    JObject.jinit_0(this)
    BasicEmailInfo.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, JR.get(commonStrings, "CONSTRUCTOR"))
        }
        this$subject <- subject
        this$textBody <- textBody
    invisible(this)
}
BasicEmailInfo.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicEmailInfo.jclass); BasicEmailInfo.jinit_2(this, jp1, jp2); this }

BasicEmailInfo.jvm_getSubject_0 <- function(this) {
        return(this$subject)
}
JR.defineMethod(BasicEmailInfo.jclass, "jm_getSubject_0", BasicEmailInfo.jvm_getSubject_0)

BasicEmailInfo.jvm_getTextBody_0 <- function(this) {
        return(this$textBody)
}
JR.defineMethod(BasicEmailInfo.jclass, "jm_getTextBody_0", BasicEmailInfo.jvm_getTextBody_0)

BasicEmailInfo.jvm_getEmailServerConfigurationInterface_0 <- function(this) {
        return(this$emailServerConfigurationInterface)
}
JR.defineMethod(BasicEmailInfo.jclass, "jm_getEmailServerConfigurationInterface_0", BasicEmailInfo.jvm_getEmailServerConfigurationInterface_0)

BasicEmailInfo.jvm_setEmailServerConfigurationInterface_1 <- function(this, emailServerConfigurationInterface) {
        this$emailServerConfigurationInterface <- emailServerConfigurationInterface
}
JR.defineMethod(BasicEmailInfo.jclass, "jm_setEmailServerConfigurationInterface_1", BasicEmailInfo.jvm_setEmailServerConfigurationInterface_1)

BasicEmailInfo.jvm_toString_0 <- function(this) {
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", JR.toString(JR.send(this, "jm_getEmailServerConfigurationInterface_0")))
        JR.send(stringBuffer, "jm_append_1", JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE"))
        JR.send(stringBuffer, "jm_append_1", "Subject: \n")
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getSubject_0"))
        JR.send(stringBuffer, "jm_append_1", "\nText Body: \n")
        JR.send(stringBuffer, "jm_append_1", JR.send(this, "jm_getTextBody_0"))
        return(JR.toString(stringBuffer))
}
JR.defineMethod(BasicEmailInfo.jclass, "jm_toString_0", BasicEmailInfo.jvm_toString_0)

BasicEmailInfo.jvm_init_0 <- function(this) {
        JR.throw(RuntimeException.jnew_0())
}
JR.defineMethod(BasicEmailInfo.jclass, "jm_init_0", BasicEmailInfo.jvm_init_0)



