# 
# AllBinary Open License Version 1 
# Copyright (c) 2025 AllBinary 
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
# package org.apache.xmlrpc

NullXmlRpcHandler.jclass <- JR.newClass("NullXmlRpcHandler", function() JObject.jclass, function() list(XmlRpcHandler.jclass),
    list(), FALSE)
NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER <- NULL
NullXmlRpcHandler.jclinitDone <- FALSE
NullXmlRpcHandler.jclinit <- function() {
    if (!NullXmlRpcHandler.jclinitDone) {
        NullXmlRpcHandler.jclinitDone <<- TRUE
        NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER <<- NullXmlRpcHandler.jnew_0()
    }
    invisible(NULL)
}
NullXmlRpcHandler.jstatic_NULL_XML_RPC_HANDLER <- function() { NullXmlRpcHandler.jclinit(); NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER }
NullXmlRpcHandler.jsetstatic_NULL_XML_RPC_HANDLER <- function(jvalue) { NullXmlRpcHandler.jclinit(); NullXmlRpcHandler.jcell_NULL_XML_RPC_HANDLER <<- jvalue; invisible(jvalue) }

NullXmlRpcHandler.jfields <- function(this) {
    invisible(NULL)
}
NullXmlRpcHandler.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    NullXmlRpcHandler.jfields(this)
    invisible(this)
}
NullXmlRpcHandler.jnew_0 <- function() { this <- JR.newObject(NullXmlRpcHandler.jclass); NullXmlRpcHandler.jinit_0(this); this }

NullXmlRpcHandler.jvm_execute_2 <- function(this, method, params) {
        return(JR.get(NullUtil.jm_getInstance_0(), "NULL_OBJECT"))
}
JR.defineMethod(NullXmlRpcHandler.jclass, "jm_execute_2", NullXmlRpcHandler.jvm_execute_2)



