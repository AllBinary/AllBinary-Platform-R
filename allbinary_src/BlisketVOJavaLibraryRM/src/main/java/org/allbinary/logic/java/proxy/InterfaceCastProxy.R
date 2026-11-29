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
# package org.allbinary.logic.java.proxy

InterfaceCastProxy.jclass <- JR.newClass("InterfaceCastProxy", function() JObject.jclass, function() list(InvocationHandler.jclass),
    list(anyType = NULL), FALSE)
InterfaceCastProxy.jclinitDone <- FALSE
InterfaceCastProxy.jclinit <- function() {
    if (!InterfaceCastProxy.jclinitDone) {
        InterfaceCastProxy.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

InterfaceCastProxy.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

InterfaceCastProxy.jinit_1 <- function(this, anyType) {
    JObject.jinit_0(this)
    InterfaceCastProxy.jfields(this)
        this$anyType <- anyType
    invisible(this)
}
InterfaceCastProxy.jnew_1 <- function(jp1) { this <- JR.newObject(InterfaceCastProxy.jclass); InterfaceCastProxy.jinit_1(this, jp1); this }

InterfaceCastProxy.jm_newInstance_1 <- function(anyType) {
        return(Proxy.jm_newProxyInstance_3(JR.send(JR.className(anyType), "jm_getClassLoader_0"), JR.send(JR.className(anyType), "jm_getInterfaces_0"), InterfaceCastProxy.jnew_1(anyType)))
}

InterfaceCastProxy.jvm_invoke_3 <- function(this, proxyObject, proxyMethod, proxyArgs) {
        methodName <- JR.send(proxyMethod, "jm_getName_0")
        realMethod <- JR.send(JR.className(this$anyType), "jm_getMethod_2", methodName, JR.send(proxyMethod, "jm_getParameterTypes_0"))
        if (!JR.send(realMethod, "jm_isAccessible_0")) {
            JR.send(realMethod, "jm_setAccessible_1", TRUE)
        }
        return(JR.send(proxyMethod, "jm_invoke_2", this$anyType, proxyArgs))
}
JR.defineMethod(InterfaceCastProxy.jclass, "jm_invoke_3", InterfaceCastProxy.jvm_invoke_3)



