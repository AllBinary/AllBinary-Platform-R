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

Email.jclass <- JR.newClass("Email", function() JObject.jclass, function() list(EmailInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, msg = NULL, properties = NULL, bs = NULL, isDebug = FALSE), FALSE)
Email.jcell_DEBUG <- NULL
Email.jcell_SMTP_HOST <- NULL
Email.jcell_SMTP_PORT <- NULL
Email.jcell_SMTP_USER <- NULL
Email.jcell_SMTP_RETURN_ADDRESS <- NULL
Email.jcell_SMTP_LOCAL_HOST <- NULL
Email.jclinitDone <- FALSE
Email.jclinit <- function() {
    if (!Email.jclinitDone) {
        Email.jclinitDone <<- TRUE
        Email.jcell_DEBUG <<- "mail.debug"
        Email.jcell_SMTP_HOST <<- "mail.smtp.host"
        Email.jcell_SMTP_PORT <<- "mail.smtp.port"
        Email.jcell_SMTP_USER <<- "mail.smtp.user"
        Email.jcell_SMTP_RETURN_ADDRESS <<- "mail.from"
        Email.jcell_SMTP_LOCAL_HOST <<- "mail.smtp.localhost"
    }
    invisible(NULL)
}
Email.jstatic_DEBUG <- function() { Email.jclinit(); Email.jcell_DEBUG }
Email.jsetstatic_DEBUG <- function(jvalue) { Email.jclinit(); Email.jcell_DEBUG <<- jvalue; invisible(jvalue) }
Email.jstatic_SMTP_HOST <- function() { Email.jclinit(); Email.jcell_SMTP_HOST }
Email.jsetstatic_SMTP_HOST <- function(jvalue) { Email.jclinit(); Email.jcell_SMTP_HOST <<- jvalue; invisible(jvalue) }
Email.jstatic_SMTP_PORT <- function() { Email.jclinit(); Email.jcell_SMTP_PORT }
Email.jsetstatic_SMTP_PORT <- function(jvalue) { Email.jclinit(); Email.jcell_SMTP_PORT <<- jvalue; invisible(jvalue) }
Email.jstatic_SMTP_USER <- function() { Email.jclinit(); Email.jcell_SMTP_USER }
Email.jsetstatic_SMTP_USER <- function(jvalue) { Email.jclinit(); Email.jcell_SMTP_USER <<- jvalue; invisible(jvalue) }
Email.jstatic_SMTP_RETURN_ADDRESS <- function() { Email.jclinit(); Email.jcell_SMTP_RETURN_ADDRESS }
Email.jsetstatic_SMTP_RETURN_ADDRESS <- function(jvalue) { Email.jclinit(); Email.jcell_SMTP_RETURN_ADDRESS <<- jvalue; invisible(jvalue) }
Email.jstatic_SMTP_LOCAL_HOST <- function() { Email.jclinit(); Email.jcell_SMTP_LOCAL_HOST }
Email.jsetstatic_SMTP_LOCAL_HOST <- function(jvalue) { Email.jclinit(); Email.jcell_SMTP_LOCAL_HOST <<- jvalue; invisible(jvalue) }

Email.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

Email.jinit_7 <- function(this, from, to, subject, server, textBody, htmlAttachment, contentBase) {
    JObject.jinit_0(this)
    Email.jfields(this)
        this$isDebug <- FALSE
        JR.send(this, "jm_init_7", from, to, subject, server, textBody, htmlAttachment, contentBase)
    invisible(this)
}
Email.jnew_7 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7) { this <- JR.newObject(Email.jclass); Email.jinit_7(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7); this }

Email.jinit_8 <- function(this, from, to, subject, server, textBody, htmlAttachment, contentBase, isDebug) {
    JObject.jinit_0(this)
    Email.jfields(this)
        this$isDebug <- isDebug
        JR.send(this, "jm_init_7", from, to, subject, server, textBody, htmlAttachment, contentBase)
    invisible(this)
}
Email.jnew_8 <- function(jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8) { this <- JR.newObject(Email.jclass); Email.jinit_8(this, jp1, jp2, jp3, jp4, jp5, jp6, jp7, jp8); this }

Email.jvm_init_7 <- function(this, from, to, subject, server, textBody, htmlAttachment, contentBase) {
        jcaught1 <- tryCatch({
            stringValidationUtil <- StringValidationUtil.jm_getInstance_0()
            mimeBodyParts <- JR.newArray(NULL, (if (!JR.send(stringValidationUtil, "jm_isEmpty_1", htmlAttachment)) 2 else 1))
            JR.aset(mimeBodyParts, 0, MimeBodyPart.jnew_0())
            JR.send(JR.aget(mimeBodyParts, 0), "jm_setText_1", textBody)
            if (!JR.send(stringValidationUtil, "jm_isEmpty_1", htmlAttachment)) {
                internetHeaders <- InternetHeaders.jnew_0()
                JR.send(internetHeaders, "jm_addHeader_2", "Content-Type", "text/html")
                if (!JR.send(stringValidationUtil, "jm_isEmpty_1", contentBase)) {
                    JR.send(internetHeaders, "jm_addHeader_2", "Content-Base", contentBase)
                }
                JR.aset(mimeBodyParts, 1, MimeBodyPart.jnew_2(internetHeaders, JR.getBytes(htmlAttachment)))
            }
            JR.send(this, "jm_init_8", server, NULL, JR.arrayOf(list(), InternetAddress.jnew_1(from)), JR.arrayOf(list(), InternetAddress.jnew_1(to)), NULL, NULL, subject, mimeBodyParts)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGINGERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, "emailConstructor", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(Email.jclass, "jm_init_7", Email.jvm_init_7)

Email.jvm_init_8 <- function(this, server, authenticator, addresses_from, addresses_to, addresses_cc, addresses_bcc, subject, mimeBodyParts) {
        this$properties <- Properties.jnew_0()
        JR.send(this$properties, "jm_put_2", Email.jstatic_SMTP_HOST(), server)
        jcaught1 <- tryCatch({
            hostName <- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
            if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", hostName)) {
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGINGERROR"))) {
                    JR.send(this$logUtil, "jm_putF_3", "Unable to get HostName so using fake", this, "init()")
                }
                JR.send(this$properties, "jm_put_2", Email.jstatic_SMTP_LOCAL_HOST(), "FakeHostName")
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", "Continuing on Exception: Unable to get HostName", this, "init()", e)
            }
            JR.send(this$properties, "jm_put_2", Email.jstatic_SMTP_LOCAL_HOST(), "FakeHostName")
            } else JR.throw(jcaught1)
        }
        if (this$isDebug) {
            JR.send(this$properties, "jm_put_2", Email.jstatic_DEBUG(), "true")
        }
        session <- Session.jm_getInstance_2(this$properties, authenticator)
        if (this$isDebug) {
            JR.send(session, "jm_setDebug_1", TRUE)
            this$bs <- ByteArrayOutputStream.jnew_0()
            printStream <- PrintStream.jnew_1(this$bs)
            JR.send(session, "jm_setDebugOut_1", printStream)
        }
        this$msg <- MimeMessage.jnew_1(session)
        JR.send(this$msg, "jm_addFrom_1", addresses_from)
        JR.send(this$msg, "jm_setRecipients_2", JR.get(Message.jstatic_RecipientType(), "TO"), addresses_to)
        JR.send(this$msg, "jm_setRecipients_2", JR.get(Message.jstatic_RecipientType(), "CC"), addresses_cc)
        JR.send(this$msg, "jm_setRecipients_2", JR.get(Message.jstatic_RecipientType(), "BCC"), addresses_bcc)
        JR.send(this$msg, "jm_setSubject_1", subject)
        mimeMultipart <- MimeMultipart.jnew_0()
        {
            i <- 0
            while (i < JR.alength(mimeBodyParts)) {
            JR.send(mimeMultipart, "jm_addBodyPart_1", JR.aget(mimeBodyParts, i))
                i <- JR.i32(i + 1)
            }
        }
        JR.send(this$msg, "jm_setContent_1", mimeMultipart)
}
JR.defineMethod(Email.jclass, "jm_init_8", Email.jvm_init_8)

Email.jvm_getMimeMessage_0 <- function(this) {
        return(this$msg)
}
JR.defineMethod(Email.jclass, "jm_getMimeMessage_0", Email.jvm_getMimeMessage_0)

Email.jvm_getDebugInfo_0 <- function(this) {
        if (this$isDebug) {
            return(JR.concat("More Logging Before This To Standard Out: ", JR.str(JR.newString(JR.toString(this$bs)))))
        } else {
            return("Debugging Is Off")
        }
}
JR.defineMethod(Email.jclass, "jm_getDebugInfo_0", Email.jvm_getDebugInfo_0)

Email.jvm_log_0 <- function(this) {
        return(JR.concat("\nHashMap: ", JR.str(JR.toString(JR.send(this, "jm_toHashMap_0")))))
}
JR.defineMethod(Email.jclass, "jm_log_0", Email.jvm_log_0)

Email.jvm_toHashMap_0 <- function(this) {
        jcaught1 <- tryCatch({
            hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
            JR.send(hashMap, "jm_put_2", EmailData.jstatic_SERVER(), JR.send(this$properties, "jm_get_1", Email.jstatic_SMTP_HOST()))
            addresses <- JR.send(this$msg, "jm_getFrom_0")
            if (!is.null(addresses)) {
                {
                    index <- 0
                    while (index < JR.alength(addresses)) {
                    JR.send(hashMap, "jm_put_2", EmailData.jstatic_FROM(), JR.toString(JR.aget(addresses, index)))
                        index <- JR.i32(index + 1)
                    }
                }
            }
            addresses <- JR.send(this$msg, "jm_getRecipients_1", JR.get(Message.jstatic_RecipientType(), "TO"))
            if (!is.null(addresses)) {
                {
                    index <- 0
                    while (index < JR.alength(addresses)) {
                    JR.send(hashMap, "jm_put_2", EmailData.jstatic_TO(), JR.toString(JR.aget(addresses, index)))
                        index <- JR.i32(index + 1)
                    }
                }
            }
            addresses <- JR.send(this$msg, "jm_getRecipients_1", JR.get(Message.jstatic_RecipientType(), "CC"))
            if (!is.null(addresses)) {
                {
                    index <- 0
                    while (index < JR.alength(addresses)) {
                    JR.send(hashMap, "jm_put_2", EmailData.jstatic_CC(), JR.toString(JR.aget(addresses, index)))
                        index <- JR.i32(index + 1)
                    }
                }
            }
            addresses <- JR.send(this$msg, "jm_getRecipients_1", JR.get(Message.jstatic_RecipientType(), "BCC"))
            if (!is.null(addresses)) {
                {
                    index <- 0
                    while (index < JR.alength(addresses)) {
                    JR.send(hashMap, "jm_put_2", EmailData.jstatic_BCC(), JR.toString(JR.aget(addresses, index)))
                        index <- JR.i32(index + 1)
                    }
                }
            }
            JR.send(hashMap, "jm_put_2", EmailData.jstatic_SUBJECT(), JR.send(this$msg, "jm_getSubject_0"))
            mimeMultipart <- JR.send(this$msg, "jm_getContent_0")
            if (!is.null(mimeMultipart)) {
                {
                    index <- 0
                    while (index < JR.send(mimeMultipart, "jm_getCount_0")) {
                    content <- JR.send(JR.send(mimeMultipart, "jm_getBodyPart_1", index), "jm_getContent_0")
                    JR.send(hashMap, "jm_put_2", EmailData.jstatic_CONTENT(), content)
                        index <- JR.i32(index + 1)
                    }
                }
            }
            return(hashMap)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "toHashMap()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(Email.jclass, "jm_toHashMap_0", Email.jvm_toHashMap_0)

Email.jvm_toXmlNode_1 <- function(this, document) {
        node <- ModDomHelper.jm_createNameValueNodes_3(document, EmailData.jstatic_NAME(), JR.send(this, "jm_toHashMap_0"))
        return(node)
}
JR.defineMethod(Email.jclass, "jm_toXmlNode_1", Email.jvm_toXmlNode_1)

Email.jvm_toXmlDoc_0 <- function(this) {
        JR.throw(Exception.jnew_1(JR.get(CommonStrings.jm_getInstance_0(), "NOT_IMPLEMENTED")))
}
JR.defineMethod(Email.jclass, "jm_toXmlDoc_0", Email.jvm_toXmlDoc_0)



