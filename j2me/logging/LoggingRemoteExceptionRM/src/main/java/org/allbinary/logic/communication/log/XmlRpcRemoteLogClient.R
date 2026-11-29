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
# package org.allbinary.logic.communication.log

XmlRpcRemoteLogClient.jclass <- JR.newClass("XmlRpcRemoteLogClient", function() XmlRpcAbeClient.jclass, function() list(),
    list(noCrypt = NULL), FALSE)
XmlRpcRemoteLogClient.jclinitDone <- FALSE
XmlRpcRemoteLogClient.jclinit <- function() {
    if (!XmlRpcRemoteLogClient.jclinitDone) {
        XmlRpcRemoteLogClient.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

XmlRpcRemoteLogClient.jfields <- function(this) {
    this$noCrypt <- NoCrypt.jnew_0()
    invisible(NULL)
}

XmlRpcRemoteLogClient.jinit_1 <- function(this, clientInfo) {
        XmlRpcAbeClient.jinit_2(this, clientInfo, "SSLLogServ.logUtil")
        XmlRpcRemoteLogClient.jfields(this)
    invisible(this)
}
XmlRpcRemoteLogClient.jnew_1 <- function(jp1) { this <- JR.newObject(XmlRpcRemoteLogClient.jclass); XmlRpcRemoteLogClient.jinit_1(this, jp1); this }

XmlRpcRemoteLogClient.jvm_get_1 <- function(this, anyType) {
        jcaught1 <- tryCatch({
            param <- BasicArrayListD.jnew_0()
            serverUrl <- JR.send(JR.send(this, "jm_getClientInfo_0"), "jm_getLicenseServer_1", JR.send(this, "jm_getServer_0"))
            index <- JR.lastIndexOf(serverUrl, "/")
            serverUrl <- JR.concat(JR.str(JR.substring(serverUrl, 0, JR.i32(index + 1))), "logservssl.php")
            xmlRpcClient <- XmlRpcClient.jnew_1(serverUrl)
            JR.send(this, "jm_setClient_1", xmlRpcClient)
            JR.send(xmlRpcClient, "jm_setBasicAuthentication_2", JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"), JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
            hashtable <- anyType
            JR.send(param, "jm_add_1", hashtable)
            result <- JR.send(xmlRpcClient, "jm_executeWithCrypt_3", JR.send(this, "jm_getRemoteMethod_0"), param, this$noCrypt)
            JR.println(JR.str(JR.concat(JR.str(JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "RESULT_")), JR.str(JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE")))), JR.str(JR.toString(result)))))
            return(result)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, IOException.jclass)) {
                e <- jcaught1
            JR.println("IOException Trying Other Servers")
            if (!JR.send(JR.send(e, "jm_getMessage_0"), "jm_startsWith_1", this$HOST_NOT_RESOLVED)) {
                return(JR.send(this, "jm_tryAnother_1", anyType))
            } else {
                JR.throw(Exception.jnew_1(this$HOST_NOT_RESOLVED_MSG))
            }
            } else if (JR.instanceOf(jcaught1, XmlRpcException.jclass)) {
                e <- jcaught1
            return(JR.send(this, "jm_tryAnother_1", anyType))
            } else if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            return(JR.send(this, "jm_tryAnother_1", anyType))
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(XmlRpcRemoteLogClient.jclass, "jm_get_1", XmlRpcRemoteLogClient.jvm_get_1)



