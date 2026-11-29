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
# package org.allbinary.logic.communication.http.request

AbeHttpRequestInfo.jclass <- JR.newClass("AbeHttpRequestInfo", function() JObject.jclass, function() list(),
    list(NAME = NULL, abeHttpRequestInfoData = NULL, commonSeps = NULL, httpUserAgent = NULL, remoteAddress = NULL, remoteHost = NULL, remoteHostByAddr = NULL, remotePort = NULL, requestedFilePath = NULL), FALSE)
AbeHttpRequestInfo.jclinitDone <- FALSE
AbeHttpRequestInfo.jclinit <- function() {
    if (!AbeHttpRequestInfo.jclinitDone) {
        AbeHttpRequestInfo.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AbeHttpRequestInfo.jfields <- function(this) {
    this$NAME <- "AbeHttpRequestInfo"
    this$abeHttpRequestInfoData <- AbeHttpRequestInfoData.jm_getInstance_0()
    this$commonSeps <- CommonSeps.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AbeHttpRequestInfo.jinit_1 <- function(this, jp1) {
    invisible(this)
}
AbeHttpRequestInfo.jnew_1 <- function(jp1) { this <- JR.newObject(AbeHttpRequestInfo.jclass); AbeHttpRequestInfo.jinit_1(this, jp1); this }

AbeHttpRequestInfo.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.get(this$abeHttpRequestInfoData, "HTTP_USER_AGENT"), this$httpUserAgent)
        JR.send(hashMap, "jm_put_2", JR.get(this$abeHttpRequestInfoData, "REMOTE_ADDRESS"), this$remoteAddress)
        JR.send(hashMap, "jm_put_2", JR.get(this$abeHttpRequestInfoData, "REMOTE_HOST"), this$remoteHost)
        JR.send(hashMap, "jm_put_2", JR.get(this$abeHttpRequestInfoData, "REMOTE_HOST_BY_ADDRESS"), this$remoteHostByAddr)
        JR.send(hashMap, "jm_put_2", JR.get(this$abeHttpRequestInfoData, "REMOTE_PORT"), this$remotePort)
        JR.send(hashMap, "jm_put_2", JR.get(this$abeHttpRequestInfoData, "REQUEST_FILE_PATH"), this$requestedFilePath)
        return(hashMap)
}
JR.defineMethod(AbeHttpRequestInfo.jclass, "jm_toHashMap_0", AbeHttpRequestInfo.jvm_toHashMap_0)

AbeHttpRequestInfo.jvm_toVector_0 <- function(this) {
        vector <- BasicArrayListD.jnew_0()
        JR.send(vector, "jm_add_1", this$httpUserAgent)
        JR.send(vector, "jm_add_1", this$remoteAddress)
        JR.send(vector, "jm_add_1", this$remoteHost)
        JR.send(vector, "jm_add_1", this$remoteHostByAddr)
        JR.send(vector, "jm_add_1", this$remotePort)
        JR.send(vector, "jm_add_1", this$requestedFilePath)
        return(vector)
}
JR.defineMethod(AbeHttpRequestInfo.jclass, "jm_toVector_0", AbeHttpRequestInfo.jvm_toVector_0)

AbeHttpRequestInfo.jvm_toString_0 <- function(this) {
        return(JR.toString(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(JR.send(StringMaker.jnew_0(), "jm_append_1", this$NAME), "jm_append_1", JR.get(this$commonSeps, "COLON_SEP")), "jm_append_1", JR.get(this$abeHttpRequestInfoData, "HTTP_USER_AGENT")), "jm_append_1", JR.get(this$commonSeps, "COLON_SEP")), "jm_append_1", this$httpUserAgent), "jm_append_1", JR.get(this$commonSeps, "SPACE")), "jm_append_1", JR.get(this$abeHttpRequestInfoData, "REMOTE_ADDRESS")), "jm_append_1", JR.get(this$commonSeps, "COLON_SEP")), "jm_append_1", this$remoteAddress), "jm_append_1", JR.get(this$commonSeps, "SPACE")), "jm_append_1", JR.get(this$abeHttpRequestInfoData, "REMOTE_HOST")), "jm_append_1", JR.get(this$commonSeps, "COLON_SEP")), "jm_append_1", this$remoteHost), "jm_append_1", JR.get(this$commonSeps, "SPACE")), "jm_append_1", JR.get(this$abeHttpRequestInfoData, "REMOTE_HOST_BY_ADDRESS")), "jm_append_1", JR.get(this$commonSeps, "COLON_SEP")), "jm_append_1", this$remoteHostByAddr), "jm_append_1", JR.get(this$commonSeps, "SPACE")), "jm_append_1", JR.get(this$abeHttpRequestInfoData, "REMOTE_PORT")), "jm_append_1", JR.get(this$commonSeps, "COLON_SEP")), "jm_append_1", this$remotePort), "jm_append_1", JR.get(this$commonSeps, "SPACE")), "jm_append_1", JR.get(this$abeHttpRequestInfoData, "REQUEST_FILE_PATH")), "jm_append_1", JR.get(this$commonSeps, "COLON_SEP")), "jm_append_1", this$requestedFilePath)))
}
JR.defineMethod(AbeHttpRequestInfo.jclass, "jm_toString_0", AbeHttpRequestInfo.jvm_toString_0)



