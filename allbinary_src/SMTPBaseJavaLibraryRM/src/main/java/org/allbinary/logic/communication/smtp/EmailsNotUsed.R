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

EmailsNotUsed.jclass <- JR.newClass("EmailsNotUsed", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, emailInfoVector = NULL), FALSE)
EmailsNotUsed.jclinitDone <- FALSE
EmailsNotUsed.jclinit <- function() {
    if (!EmailsNotUsed.jclinitDone) {
        EmailsNotUsed.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

EmailsNotUsed.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

EmailsNotUsed.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    EmailsNotUsed.jfields(this)
        this$emailInfoVector <- BasicArrayListD.jnew_0()
    invisible(this)
}
EmailsNotUsed.jnew_0 <- function() { this <- JR.newObject(EmailsNotUsed.jclass); EmailsNotUsed.jinit_0(this); this }

EmailsNotUsed.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PAYMENT"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "toXmlNode")
            }
            node <- JR.send(document, "jm_createElement_1", EmailData.jstatic_NAME())
            size <- JR.send(this$emailInfoVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                email <- JR.send(this$emailInfoVector, "jm_get_1", index)
                emailNode <- JR.send(email, "jm_toXmlNode_1", document)
                if (!is.null(emailNode)) {
                    JR.send(node, "jm_appendChild_1", emailNode)
                }
                    index <- JR.i32(index + 1)
                }
            }
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PAYMENT"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "END"), this, "toXmlNode()")
            }
            return(node)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "toXmlNode()", e)
            }
            error <- "Error Processing Order.  Please contact us if error persists.<p/>"
            return(BasicErrorNodeUtil.jm_get_2(document, error))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(EmailsNotUsed.jclass, "jm_toXmlNode_1", EmailsNotUsed.jvm_toXmlNode_1)



