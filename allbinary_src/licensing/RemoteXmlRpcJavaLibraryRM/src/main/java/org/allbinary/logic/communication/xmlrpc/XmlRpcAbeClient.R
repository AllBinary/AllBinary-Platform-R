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
# package org.allbinary.logic.communication.xmlrpc

XmlRpcAbeClient.jclass <- JR.newClass("XmlRpcAbeClient", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, remoteMethod = NULL, clientInfo = NULL, client = NULL, server = 0, start = 0, maxServers = 0, isDone = FALSE, START_SERVER = NULL, TRYING = NULL, SEP = NULL, CLIENT_INFO = NULL, RESULT = NULL, INVALID = NULL, EXCEPTION_IN_CLIENT = NULL, SERVER_REPORTED_ERROR = NULL, UNKNOWN_ERROR = NULL, TRYING_OTHER_SERVERS = NULL, HOST_NOT_RESOLVED_MSG = NULL, HOST_NOT_RESOLVED = NULL, myRandomFactory = NULL), FALSE)
XmlRpcAbeClient.jcell_isOnline <- FALSE
XmlRpcAbeClient.jclinitDone <- FALSE
XmlRpcAbeClient.jclinit <- function() {
    if (!XmlRpcAbeClient.jclinitDone) {
        XmlRpcAbeClient.jclinitDone <<- TRUE
        XmlRpcAbeClient.jcell_isOnline <<- TRUE
    }
    invisible(NULL)
}
XmlRpcAbeClient.jstatic_isOnline <- function() { XmlRpcAbeClient.jclinit(); XmlRpcAbeClient.jcell_isOnline }
XmlRpcAbeClient.jsetstatic_isOnline <- function(jvalue) { XmlRpcAbeClient.jclinit(); XmlRpcAbeClient.jcell_isOnline <<- jvalue; invisible(jvalue) }

XmlRpcAbeClient.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    this$client <- NullXmlRpcHandler.jstatic_NULL_XML_RPC_HANDLER()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    this$START_SERVER <- "Start With Server #"
    this$TRYING <- "Trying Server #"
    this$SEP <- JR.get(CommonLabels.jm_getInstance_0(), "COLON_SEP")
    this$CLIENT_INFO <- "Client Info: \n"
    this$RESULT <- JR.concat(JR.str(JR.get(CommonLabels.jm_getInstance_0(), "RESULT_")), JR.str(JR.get(CommonSeps.jm_getInstance_0(), "NEW_LINE")))
    this$INVALID <- "License data is Invalid Trying Other Servers"
    this$EXCEPTION_IN_CLIENT <- "Exception in client"
    this$SERVER_REPORTED_ERROR <- "Server reported error"
    this$UNKNOWN_ERROR <- "Unknown License Retrieval Failure"
    this$TRYING_OTHER_SERVERS <- "IOException Trying Other Servers"
    this$HOST_NOT_RESOLVED_MSG <- "Not Trying Again Since Host Unresolved"
    this$HOST_NOT_RESOLVED <- "Host is unresolved"
    this$myRandomFactory <- MyRandomFactory.jm_getInstance_0()
    invisible(NULL)
}

XmlRpcAbeClient.jinit_2 <- function(this, clientInfo, remoteMethod) {
    JObject.jinit_0(this)
    XmlRpcAbeClient.jfields(this)
        this$remoteMethod <- remoteMethod
        this$clientInfo <- clientInfo
        if (JR.send(clientInfo, "jm_getNumberOfLicenseServers_0") > 1) {
            this$maxServers <- JR.i32(JR.send(clientInfo, "jm_getNumberOfLicenseServers_0") - 2)
            this$start <- JR.i32(JR.send(this$myRandomFactory, "jm_getAbsoluteNextInt_1", this$maxServers) + 1)
        } else if (JR.send(clientInfo, "jm_getNumberOfLicenseServers_0") == 1) {
            this$maxServers <- 0
            this$start <- 0
        }
        this$isDone <- FALSE
        this$server <- this$start
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", this$START_SERVER)
        JR.send(stringBuffer, "jm_appendint_1", JR.send(this, "jm_getServer_0"))
        JR.send(stringBuffer, "jm_append_1", this$SEP)
        JR.send(stringBuffer, "jm_append_1", JR.send(clientInfo, "jm_getLicenseServer_1", JR.send(this, "jm_getServer_0")))
        JR.send(this$logUtil, "jm_putF_3", JR.toString(stringBuffer), this, JR.get(this$commonStrings, "CONSTRUCTOR"))
    invisible(this)
}
XmlRpcAbeClient.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(XmlRpcAbeClient.jclass); XmlRpcAbeClient.jinit_2(this, jp1, jp2); this }

XmlRpcAbeClient.jvm_get_1 <- function(this, anyType) {
        ForcedLogUtil.jm_log_2(JR.get(this$commonStrings, "NOT_IMPLEMENTED"), this)
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_get_1", XmlRpcAbeClient.jvm_get_1)

XmlRpcAbeClient.jvm_tryAnother_1 <- function(this, anyType) {
        if (JR.send(this, "jm_getServer_0") < JR.send(this, "jm_getMaxServers_0")) {
            JR.send(this, "jm_setServer_1", JR.i32(JR.send(this, "jm_getServer_0") + 1))
        } else {
            JR.send(this, "jm_setServer_1", 0)
        }
        if (JR.send(this, "jm_getServer_0") != JR.send(this, "jm_getStart_0") && !JR.send(this, "jm_isIsDone_0")) {
            return(JR.send(this, "jm_get_1", anyType))
        } else {
            JR.send(this, "jm_setIsDone_1", TRUE)
        }
        JR.throw(Exception.jnew_1("Tried All Servers But Still Failed"))
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_tryAnother_1", XmlRpcAbeClient.jvm_tryAnother_1)

XmlRpcAbeClient.jvm_getClientInfo_0 <- function(this) {
        return(this$clientInfo)
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_getClientInfo_0", XmlRpcAbeClient.jvm_getClientInfo_0)

XmlRpcAbeClient.jvm_getClient_0 <- function(this) {
        return(this$client)
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_getClient_0", XmlRpcAbeClient.jvm_getClient_0)

XmlRpcAbeClient.jvm_setClient_1 <- function(this, client) {
        this$client <- client
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_setClient_1", XmlRpcAbeClient.jvm_setClient_1)

XmlRpcAbeClient.jvm_getServer_0 <- function(this) {
        return(this$server)
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_getServer_0", XmlRpcAbeClient.jvm_getServer_0)

XmlRpcAbeClient.jvm_setServer_1 <- function(this, server) {
        this$server <- server
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_setServer_1", XmlRpcAbeClient.jvm_setServer_1)

XmlRpcAbeClient.jvm_getStart_0 <- function(this) {
        return(this$start)
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_getStart_0", XmlRpcAbeClient.jvm_getStart_0)

XmlRpcAbeClient.jvm_setStart_1 <- function(this, start) {
        this$start <- start
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_setStart_1", XmlRpcAbeClient.jvm_setStart_1)

XmlRpcAbeClient.jvm_getMaxServers_0 <- function(this) {
        return(this$maxServers)
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_getMaxServers_0", XmlRpcAbeClient.jvm_getMaxServers_0)

XmlRpcAbeClient.jvm_setMaxServers_1 <- function(this, maxServers) {
        this$maxServers <- maxServers
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_setMaxServers_1", XmlRpcAbeClient.jvm_setMaxServers_1)

XmlRpcAbeClient.jvm_isIsDone_0 <- function(this) {
        return(this$isDone)
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_isIsDone_0", XmlRpcAbeClient.jvm_isIsDone_0)

XmlRpcAbeClient.jvm_setIsDone_1 <- function(this, isDone) {
        this$isDone <- isDone
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_setIsDone_1", XmlRpcAbeClient.jvm_setIsDone_1)

XmlRpcAbeClient.jvm_getRemoteMethod_0 <- function(this) {
        return(this$remoteMethod)
}
JR.defineMethod(XmlRpcAbeClient.jclass, "jm_getRemoteMethod_0", XmlRpcAbeClient.jvm_getRemoteMethod_0)



