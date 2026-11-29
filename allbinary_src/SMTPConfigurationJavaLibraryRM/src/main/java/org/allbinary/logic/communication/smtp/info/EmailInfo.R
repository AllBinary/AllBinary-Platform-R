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

EmailInfo.jclass <- JR.newClass("EmailInfo", function() JObject.jclass, function() list(),
    list(logUtil = NULL, basicEmailInfo = NULL, htmlAttachment = NULL, contentBase = NULL), FALSE)
EmailInfo.jclinitDone <- FALSE
EmailInfo.jclinit <- function() {
    if (!EmailInfo.jclinitDone) {
        EmailInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EmailInfo.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

EmailInfo.jinit_1 <- function(this, basicEmailInfo) {
    JObject.jinit_0(this)
    EmailInfo.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, JR.get(commonStrings, "CONSTRUCTOR"))
        }
        JR.send(this, "jm_init_3", basicEmailInfo, NULL, NULL)
    invisible(this)
}
EmailInfo.jnew_1 <- function(jp1) { this <- JR.newObject(EmailInfo.jclass); EmailInfo.jinit_1(this, jp1); this }

EmailInfo.jinit_3 <- function(this, basicEmailInfo, htmlAttachment, contentBase) {
    JObject.jinit_0(this)
    EmailInfo.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, JR.get(commonStrings, "CONSTRUCTOR"))
        }
        JR.send(this, "jm_init_3", basicEmailInfo, NULL, NULL)
    invisible(this)
}
EmailInfo.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(EmailInfo.jclass); EmailInfo.jinit_3(this, jp1, jp2, jp3); this }

EmailInfo.jvm_init_3 <- function(this, basicEmailInfo, htmlAttachment, contentBase) {
        this$basicEmailInfo <- basicEmailInfo
        this$htmlAttachment <- htmlAttachment
        this$contentBase <- contentBase
}
JR.defineMethod(EmailInfo.jclass, "jm_init_3", EmailInfo.jvm_init_3)

EmailInfo.jvm_getBasicEmailInfo_0 <- function(this) {
        return(this$basicEmailInfo)
}
JR.defineMethod(EmailInfo.jclass, "jm_getBasicEmailInfo_0", EmailInfo.jvm_getBasicEmailInfo_0)

EmailInfo.jvm_getHtmlAttachment_0 <- function(this) {
        return(this$htmlAttachment)
}
JR.defineMethod(EmailInfo.jclass, "jm_getHtmlAttachment_0", EmailInfo.jvm_getHtmlAttachment_0)

EmailInfo.jvm_getContentBase_0 <- function(this) {
        return(this$contentBase)
}
JR.defineMethod(EmailInfo.jclass, "jm_getContentBase_0", EmailInfo.jvm_getContentBase_0)

EmailInfo.jvm_toString_0 <- function(this) {
        return(JR.concat("Email Info: \n ", JR.str(JR.toString(JR.send(this, "jm_getBasicEmailInfo_0")))))
}
JR.defineMethod(EmailInfo.jclass, "jm_toString_0", EmailInfo.jvm_toString_0)



