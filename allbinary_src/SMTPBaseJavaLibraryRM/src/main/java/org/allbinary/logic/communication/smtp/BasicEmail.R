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
# package org.allbinary.logic.communication.smtp

BasicEmail.jclass <- JR.newClass("BasicEmail", function() JObject.jclass, function() list(EmailInterface.jclass),
    list(email = NULL), FALSE)
BasicEmail.jclinitDone <- FALSE
BasicEmail.jclinit <- function() {
    if (!BasicEmail.jclinitDone) {
        BasicEmail.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicEmail.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

BasicEmail.jinit_2 <- function(this, emailInfo, to) {
    JObject.jinit_0(this)
    BasicEmail.jfields(this)
        basicEmailInfo <- JR.send(emailInfo, "jm_getBasicEmailInfo_0")
        this$email <- AbEmail.jnew_7(JR.send(JR.send(basicEmailInfo, "jm_getEmailServerConfigurationInterface_0"), "jm_getSmtpServer_0"), JR.send(JR.send(basicEmailInfo, "jm_getEmailServerConfigurationInterface_0"), "jm_getAccountName_0"), to, JR.send(basicEmailInfo, "jm_getSubject_0"), JR.send(basicEmailInfo, "jm_getTextBody_0"), JR.send(emailInfo, "jm_getHtmlAttachment_0"), JR.send(emailInfo, "jm_getContentBase_0"))
    invisible(this)
}
BasicEmail.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(BasicEmail.jclass); BasicEmail.jinit_2(this, jp1, jp2); this }

BasicEmail.jvm_getEmail_0 <- function(this) {
        return(JR.send(this$email, "jm_getEmail_0"))
}
JR.defineMethod(BasicEmail.jclass, "jm_getEmail_0", BasicEmail.jvm_getEmail_0)

BasicEmail.jvm_getMimeMessage_0 <- function(this) {
        return(JR.send(this$email, "jm_getMimeMessage_0"))
}
JR.defineMethod(BasicEmail.jclass, "jm_getMimeMessage_0", BasicEmail.jvm_getMimeMessage_0)

BasicEmail.jvm_getDebugInfo_0 <- function(this) {
        return(JR.send(this$email, "jm_getDebugInfo_0"))
}
JR.defineMethod(BasicEmail.jclass, "jm_getDebugInfo_0", BasicEmail.jvm_getDebugInfo_0)

BasicEmail.jvm_log_0 <- function(this) {
        return(JR.send(this$email, "jm_log_0"))
}
JR.defineMethod(BasicEmail.jclass, "jm_log_0", BasicEmail.jvm_log_0)

BasicEmail.jvm_toHashMap_0 <- function(this) {
        return(JR.send(this$email, "jm_toHashMap_0"))
}
JR.defineMethod(BasicEmail.jclass, "jm_toHashMap_0", BasicEmail.jvm_toHashMap_0)

BasicEmail.jvm_toXmlNode_1 <- function(this, document) {
        return(JR.send(this$email, "jm_toXmlNode_1", document))
}
JR.defineMethod(BasicEmail.jclass, "jm_toXmlNode_1", BasicEmail.jvm_toXmlNode_1)

BasicEmail.jvm_toXmlDoc_0 <- function(this) {
        return(JR.send(this$email, "jm_toXmlDoc_0"))
}
JR.defineMethod(BasicEmail.jclass, "jm_toXmlDoc_0", BasicEmail.jvm_toXmlDoc_0)



