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

AbEmail.jclass <- JR.newClass("AbEmail", function() JObject.jclass, function() list(EmailInterface.jclass),
    list(email = NULL), FALSE)
AbEmail.jclinitDone <- FALSE
AbEmail.jclinit <- function() {
    if (!AbEmail.jclinitDone) {
        AbEmail.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbEmail.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AbEmail.jinit_7 <- function(this, server, from, to, subject, textBody, htmlAttachment, contentBase) {
    JObject.jinit_0(this)
    AbEmail.jfields(this)
        if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGINGERROR"))) {
            this$email <- Email.jnew_8(from, to, subject, server, textBody, htmlAttachment, contentBase, TRUE)
        } else {
            this$email <- Email.jnew_7(from, to, subject, server, textBody, htmlAttachment, contentBase)
        }
    invisible(this)
}
AbEmail.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(AbEmail.jclass); AbEmail.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

AbEmail.jvm_getMimeMessage_0 <- function(this) {
        return(JR.send(this$email, "jm_getMimeMessage_0"))
}
JR.defineMethod(AbEmail.jclass, "jm_getMimeMessage_0", AbEmail.jvm_getMimeMessage_0)

AbEmail.jvm_getDebugInfo_0 <- function(this) {
        return(JR.send(this$email, "jm_getDebugInfo_0"))
}
JR.defineMethod(AbEmail.jclass, "jm_getDebugInfo_0", AbEmail.jvm_getDebugInfo_0)

AbEmail.jvm_log_0 <- function(this) {
        return(JR.send(this$email, "jm_log_0"))
}
JR.defineMethod(AbEmail.jclass, "jm_log_0", AbEmail.jvm_log_0)

AbEmail.jvm_toHashMap_0 <- function(this) {
        return(JR.send(this$email, "jm_toHashMap_0"))
}
JR.defineMethod(AbEmail.jclass, "jm_toHashMap_0", AbEmail.jvm_toHashMap_0)

AbEmail.jvm_toXmlNode_1 <- function(this, document) {
        return(JR.send(this$email, "jm_toXmlNode_1", document))
}
JR.defineMethod(AbEmail.jclass, "jm_toXmlNode_1", AbEmail.jvm_toXmlNode_1)

AbEmail.jvm_getEmail_0 <- function(this) {
        return(this$email)
}
JR.defineMethod(AbEmail.jclass, "jm_getEmail_0", AbEmail.jvm_getEmail_0)

AbEmail.jvm_toXmlDoc_0 <- function(this) {
        return(JR.send(this$email, "jm_toXmlDoc_0"))
}
JR.defineMethod(AbEmail.jclass, "jm_toXmlDoc_0", AbEmail.jvm_toXmlDoc_0)



