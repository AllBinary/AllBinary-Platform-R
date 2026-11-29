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
# package org.allbinary.game.score.remote

XmlRpcRemoteHighScoresClient.jclass <- JR.newClass("XmlRpcRemoteHighScoresClient", function() XmlRpcAbeClient.jclass, function() list(),
    list(logUtil = NULL, page = NULL), FALSE)
XmlRpcRemoteHighScoresClient.jclinitDone <- FALSE
XmlRpcRemoteHighScoresClient.jclinit <- function() {
    if (!XmlRpcRemoteHighScoresClient.jclinitDone) {
        XmlRpcRemoteHighScoresClient.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

XmlRpcRemoteHighScoresClient.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

XmlRpcRemoteHighScoresClient.jinit_3 <- function(this, clientInfo, page, remoteMethod) {
        XmlRpcAbeClient.jinit_2(this, clientInfo, remoteMethod)
        XmlRpcRemoteHighScoresClient.jfields(this)
        this$page <- page
        JR.send(this, "jm_setServer_1", 0)
    invisible(this)
}
XmlRpcRemoteHighScoresClient.jnew_3 <- function(jp1, jp2, jp3) { this <- JR.newObject(XmlRpcRemoteHighScoresClient.jclass); XmlRpcRemoteHighScoresClient.jinit_3(this, jp1, jp2, jp3); this }

XmlRpcRemoteHighScoresClient.jvm_get_2 <- function(this, anyType, cryptInterface) {
        jcaught1 <- tryCatch({
            param <- BasicArrayListD.jnew_0()
            serverUrl <- JR.send(JR.send(this, "jm_getClientInfo_0"), "jm_getLicenseServer_1", JR.send(this, "jm_getServer_0"))
            index <- JR.lastIndexOf(serverUrl, utf8ToInt("/"))
            serverUrl <- JR.concat(JR.str(JR.substring(serverUrl, 0, JR.i32(index + 1))), JR.str(this$page))
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", this$TRYING)
            JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getServer_0"))
            JR.send(stringBuffer, "jm_append_1", this$SEP)
            JR.send(stringBuffer, "jm_append_1", serverUrl)
            JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "GET"))
            xmlRpcClient <- XmlRpcClient.jnew_1(serverUrl)
            JR.send(this, "jm_setClient_1", xmlRpcClient)
            JR.send(xmlRpcClient, "jm_setBasicAuthentication_2", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            hashtable <- anyType
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$CLIENT_INFO), JR.str(JR.toString(hashtable))), this, JR.get(this$commonStrings, "GET"))
            JR.send(param, "jm_add_1", hashtable)
            result <- JR.send(xmlRpcClient, "jm_executeWithCrypt_3", JR.send(this, "jm_getRemoteMethod_0"), param, cryptInterface)
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$RESULT), JR.str(JR.toString(result))), this, JR.get(this$commonStrings, "GET"))
            XmlRpcAbeClient.jsetstatic_isOnline(TRUE)
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, IOException.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", JR.concat(JR.str(this$TRYING_OTHER_SERVERS), JR.str(JR.send(ExceptionUtil.jm_getInstance_0(), "jm_getStackTrace_1", e))), this, JR.get(this$commonStrings, "GET"), e)
            if (!JR.send(JR.send(e, "jm_getMessage_0"), "jm_startsWith_1", this$HOST_NOT_RESOLVED)) {
                return(JR.send(this, "jm_tryAnother_1", anyType))
            } else {
                JR.throw(Exception.jnew_1(this$HOST_NOT_RESOLVED_MSG))
            }
            } else if (JR.instanceOf(jcaught1, XmlRpcException.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", this$SERVER_REPORTED_ERROR, this, JR.get(this$commonStrings, "GET"), e)
            return(JR.send(this, "jm_tryAnother_1", anyType))
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", this$UNKNOWN_ERROR, this, JR.get(this$commonStrings, "GET"), e)
            return(JR.send(this, "jm_tryAnother_1", anyType))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(XmlRpcRemoteHighScoresClient.jclass, "jm_get_2", XmlRpcRemoteHighScoresClient.jvm_get_2)



