# Generated Code Do Not Modify
# package org.apache.xmlrpc

XmlRpcClient.jclass <- JR.newClass("XmlRpcClient", function() JObject.jclass, function() list(XmlRpcHandler.jclass),
    list(url = NULL), FALSE)
XmlRpcClient.jclinitDone <- FALSE
XmlRpcClient.jclinit <- function() {
    if (!XmlRpcClient.jclinitDone) {
        XmlRpcClient.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

XmlRpcClient.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

XmlRpcClient.jinit_1 <- function(this, url) {
    JObject.jinit_0(this)
    XmlRpcClient.jfields(this)
        this$url <- URL.jnew_1(url)
    invisible(this)
}
XmlRpcClient.jnew_1 <- function(jp1) { this <- JR.newObject(XmlRpcClient.jclass); XmlRpcClient.jinit_1(this, jp1); this }

XmlRpcClient.jvm_getURL_0 <- function(this) {
        return(this$url)
}
JR.defineMethod(XmlRpcClient.jclass, "jm_getURL_0", XmlRpcClient.jvm_getURL_0)

XmlRpcClient.jvm_setBasicAuthentication_2 <- function(this, user, password) {
}
JR.defineMethod(XmlRpcClient.jclass, "jm_setBasicAuthentication_2", XmlRpcClient.jvm_setBasicAuthentication_2)

XmlRpcClient.jvm_execute_2 <- function(this, method, params) {
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}
JR.defineMethod(XmlRpcClient.jclass, "jm_execute_2", XmlRpcClient.jvm_execute_2)

XmlRpcClient.jvm_executeWithCrypt_3 <- function(this, method, params, cryptInterface) {
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}
JR.defineMethod(XmlRpcClient.jclass, "jm_executeWithCrypt_3", XmlRpcClient.jvm_executeWithCrypt_3)



