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
# package org.allbinary.logic.communication.smtp.configuration.server

EmailServerConfiguration.jclass <- JR.newClass("EmailServerConfiguration", function() JObject.jclass, function() list(EmailServerConfigurationInterface.jclass),
    list(logUtil = NULL, accountName = NULL, password = NULL, smtpServer = NULL), FALSE)
EmailServerConfiguration.jclinitDone <- FALSE
EmailServerConfiguration.jclinit <- function() {
    if (!EmailServerConfiguration.jclinitDone) {
        EmailServerConfiguration.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EmailServerConfiguration.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

EmailServerConfiguration.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EmailServerConfiguration.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, JR.get(commonStrings, "CONSTRUCTOR"))
        }
        JR.send(this, "jm_setSmtpServer_1", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
    invisible(this)
}
EmailServerConfiguration.jnew_0 <- function() { this <- JR.newObject(EmailServerConfiguration.jclass); EmailServerConfiguration.jinit_0(this); this }

EmailServerConfiguration.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    EmailServerConfiguration.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, "EmailServerConfiguration(HashMap)")
        }
        JR.send(this, "jm_setAccountName_1", JR.send(hashMap, "jm_get_1", EmailServerConfigurationData.jstatic_ACCOUNT()))
        JR.send(this, "jm_setPassword_1", JR.send(hashMap, "jm_get_1", EmailServerConfigurationData.jstatic_PASSWORD()))
        JR.send(this, "jm_setSmtpServer_1", JR.send(hashMap, "jm_get_1", EmailServerConfigurationData.jstatic_SERVER()))
        JR.send(this, "jm_log_0")
    invisible(this)
}
EmailServerConfiguration.jnew_1 <- function(jp1) { this <- JR.newObject(EmailServerConfiguration.jclass); EmailServerConfiguration.jinit_1(this, jp1); this }

EmailServerConfiguration.jinit_3 <- function(this, account, password, server) {
    JObject.jinit_0(this)
    EmailServerConfiguration.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            commonStrings <- CommonStrings.jm_getInstance_0()
            JR.send(this$logUtil, "jm_putF_3", JR.get(commonStrings, "START"), this, "EmailServerConfiguration(HashMap)")
        }
        JR.send(this, "jm_setAccountName_1", account)
        JR.send(this, "jm_setPassword_1", password)
        JR.send(this, "jm_setSmtpServer_1", server)
        JR.send(this, "jm_log_0")
    invisible(this)
}
EmailServerConfiguration.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(EmailServerConfiguration.jclass); EmailServerConfiguration.jinit_3(this, jp1, jp2, jp3); this }

EmailServerConfiguration.jvm_setSmtpServer_1 <- function(this, value) {
        this$smtpServer <- value
}
JR.defineMethod(EmailServerConfiguration.jclass, "jm_setSmtpServer_1", EmailServerConfiguration.jvm_setSmtpServer_1)

EmailServerConfiguration.jvm_getSmtpServer_0 <- function(this) {
        return(this$smtpServer)
}
JR.defineMethod(EmailServerConfiguration.jclass, "jm_getSmtpServer_0", EmailServerConfiguration.jvm_getSmtpServer_0)

EmailServerConfiguration.jvm_getAccountName_0 <- function(this) {
        return(this$accountName)
}
JR.defineMethod(EmailServerConfiguration.jclass, "jm_getAccountName_0", EmailServerConfiguration.jvm_getAccountName_0)

EmailServerConfiguration.jvm_setAccountName_1 <- function(this, accountName) {
        this$accountName <- accountName
}
JR.defineMethod(EmailServerConfiguration.jclass, "jm_setAccountName_1", EmailServerConfiguration.jvm_setAccountName_1)

EmailServerConfiguration.jvm_getPassword_0 <- function(this) {
        return(this$password)
}
JR.defineMethod(EmailServerConfiguration.jclass, "jm_getPassword_0", EmailServerConfiguration.jvm_getPassword_0)

EmailServerConfiguration.jvm_setPassword_1 <- function(this, password) {
        this$password <- password
}
JR.defineMethod(EmailServerConfiguration.jclass, "jm_setPassword_1", EmailServerConfiguration.jvm_setPassword_1)

EmailServerConfiguration.jvm_log_0 <- function(this) {
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
            JR.send(this$logUtil, "jm_putF_3", JR.send(this, "jm_toString_0"), this, "EmailServerConfiguration")
        }
}
JR.defineMethod(EmailServerConfiguration.jclass, "jm_log_0", EmailServerConfiguration.jvm_log_0)

EmailServerConfiguration.jvm_toString_0 <- function(this) {
        return(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.concat("Email Server Configuration:\n", "Smtp Server: \n")), JR.str(JR.send(this, "jm_getSmtpServer_0")))), "\nAccount Name: ")), JR.str(JR.send(this, "jm_getAccountName_0")))), "\nPassword: ")), JR.str(JR.send(this, "jm_getPassword_0"))))
}
JR.defineMethod(EmailServerConfiguration.jclass, "jm_toString_0", EmailServerConfiguration.jvm_toString_0)



