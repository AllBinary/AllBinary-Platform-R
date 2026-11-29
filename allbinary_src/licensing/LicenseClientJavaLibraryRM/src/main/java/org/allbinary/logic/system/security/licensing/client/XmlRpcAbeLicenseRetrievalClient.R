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
# package org.allbinary.logic.system.security.licensing.client

XmlRpcAbeLicenseRetrievalClient.jclass <- JR.newClass("XmlRpcAbeLicenseRetrievalClient", function() XmlRpcAbeClient.jclass, function() list(),
    list(logUtil = NULL), FALSE)
XmlRpcAbeLicenseRetrievalClient.jclinitDone <- FALSE
XmlRpcAbeLicenseRetrievalClient.jclinit <- function() {
    if (!XmlRpcAbeLicenseRetrievalClient.jclinitDone) {
        XmlRpcAbeLicenseRetrievalClient.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

XmlRpcAbeLicenseRetrievalClient.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

XmlRpcAbeLicenseRetrievalClient.jinit_1 <- function(this, clientInfo) {
        XmlRpcAbeClient.jinit_2(this, clientInfo, "LicServ.getLicense")
        XmlRpcAbeLicenseRetrievalClient.jfields(this)
    invisible(this)
}
XmlRpcAbeLicenseRetrievalClient.jnew_1 <- function(jp1) { this <- JR.newObject(XmlRpcAbeLicenseRetrievalClient.jclass); XmlRpcAbeLicenseRetrievalClient.jinit_1(this, jp1); this }

XmlRpcAbeLicenseRetrievalClient.jvm_get_2 <- function(this, anyType, cryptInterface) {
        jcaught1 <- tryCatch({
            server <- JR.send(JR.send(this, "jm_getClientInfo_0"), "jm_getLicenseServer_1", JR.send(this, "jm_getServer_0"))
            stringBuffer <- StringMaker.jnew_0()
            JR.send(stringBuffer, "jm_append_1", this$TRYING)
            JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getServer_0"))
            JR.send(stringBuffer, "jm_append_1", this$SEP)
            JR.send(stringBuffer, "jm_append_1", server)
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "START_LABEL")), JR.str(JR.toString(stringBuffer))), this, JR.get(this$commonStrings, "GET"))
            param <- BasicArrayListD.jnew_0()
            xmlRpcClient <- XmlRpcClient.jnew_1(server)
            JR.send(this, "jm_setClient_1", xmlRpcClient)
            JR.send(xmlRpcClient, "jm_setBasicAuthentication_2", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            hashtable <- JR.send(JR.send(this, "jm_getClientInfo_0"), "jm_toHashtable_0")
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$CLIENT_INFO), JR.str(JR.toString(hashtable))), this, JR.get(this$commonStrings, "GET"))
            JR.send(param, "jm_add_1", hashtable)
            result <- JR.send(xmlRpcClient, "jm_executeWithCrypt_3", JR.send(this, "jm_getRemoteMethod_0"), param, cryptInterface)
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$RESULT), JR.str(JR.toString(result))), this, JR.get(this$commonStrings, "GET"))
            resultHashtable <- result
            if (!AbeClientLicense.jm_hasRequiredKeys_1(resultHashtable)) {
                JR.send(this$logUtil, "jm_putF_3", this$INVALID, this, JR.get(this$commonStrings, "GET"))
                return(JR.send(this, "jm_tryAnother_1", anyType))
            }
            abeLicenseInterface <- AbeClientLicense.jnew_1(resultHashtable)
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(JR.get(this$commonStrings, "END")), JR.str(JR.toString(stringBuffer))), this, JR.get(this$commonStrings, "GET"))
            XmlRpcAbeClient.jsetstatic_isOnline(TRUE)
            return(abeLicenseInterface)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, IOException.jclass)) {
                e <- jcaught1
            JR.send(this$logUtil, "jm_put_4", this$EXCEPTION_IN_CLIENT, this, JR.get(this$commonStrings, "GET"), e)
            JR.send(this$logUtil, "jm_putF_3", JR.concat(JR.str(this$TRYING_OTHER_SERVERS), JR.str(JR.send(ExceptionUtil.jm_getInstance_0(), "jm_getStackTrace_1", e))), this, JR.get(this$commonStrings, "GET"))
            if (!JR.send(JR.send(e, "jm_getMessage_0"), "jm_startsWith_1", this$HOST_NOT_RESOLVED)) {
                return(JR.send(this, "jm_tryAnother_1", anyType))
            } else {
                XmlRpcAbeClient.jsetstatic_isOnline(FALSE)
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
JR.defineMethod(XmlRpcAbeLicenseRetrievalClient.jclass, "jm_get_2", XmlRpcAbeLicenseRetrievalClient.jvm_get_2)



