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
# package org.allbinary.logic.communication.http.request.session

BasicWeblisketSession.jclass <- JR.newClass("BasicWeblisketSession", function() JObject.jclass, function() list(),
    list(session = NULL, pageContext = NULL), FALSE)
BasicWeblisketSession.jclinitDone <- FALSE
BasicWeblisketSession.jclinit <- function() {
    if (!BasicWeblisketSession.jclinitDone) {
        BasicWeblisketSession.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicWeblisketSession.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

BasicWeblisketSession.jinit_1 <- function(this, pageContext) {
    JObject.jinit_0(this)
    BasicWeblisketSession.jfields(this)
        this$pageContext <- pageContext
        request <- JR.send(pageContext, "jm_getRequest_0")
        this$session <- JR.send(request, "jm_getSession_1", TRUE)
    invisible(this)
}
BasicWeblisketSession.jnew_1 <- function(jp1) { this <- JR.newObject(BasicWeblisketSession.jclass); BasicWeblisketSession.jinit_1(this, jp1); this }

BasicWeblisketSession.jvm_setRole_1 <- function(this, aRole) {
        JR.send(this$session, "jm_setAttribute_2", JR.toString(BasicUserRoleData.jstatic_NAME()), aRole)
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_setRole_1", BasicWeblisketSession.jvm_setRole_1)

BasicWeblisketSession.jvm_getRole_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", JR.toString(BasicUserRoleData.jstatic_NAME())))
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_getRole_0", BasicWeblisketSession.jvm_getRole_0)

BasicWeblisketSession.jvm_setPassword_1 <- function(this, password) {
        JR.send(this$session, "jm_setAttribute_2", UserData.jstatic_PASSWORD(), password)
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_setPassword_1", BasicWeblisketSession.jvm_setPassword_1)

BasicWeblisketSession.jvm_setUserName_1 <- function(this, userName) {
        JR.send(this$session, "jm_setAttribute_2", UserData.jstatic_USERNAME(), userName)
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_setUserName_1", BasicWeblisketSession.jvm_setUserName_1)

BasicWeblisketSession.jvm_setPaymentMethod_1 <- function(this, value) {
        JR.send(this$session, "jm_setAttribute_2", JR.toString(PaymentGatewayData.jstatic_NAME()), value)
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_setPaymentMethod_1", BasicWeblisketSession.jvm_setPaymentMethod_1)

BasicWeblisketSession.jvm_setAuthenticated_0 <- function(this) {
        JR.send(this$session, "jm_setAttribute_2", WeblisketSessionData.jstatic_AUTHENTICATED(), JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_STRING"))
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_setAuthenticated_0", BasicWeblisketSession.jvm_setAuthenticated_0)

BasicWeblisketSession.jvm_setAttempts_1 <- function(this, value) {
        JR.send(this$session, "jm_setAttribute_2", WeblisketSessionData.jstatic_ATTEMPTS(), value)
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_setAttempts_1", BasicWeblisketSession.jvm_setAttempts_1)

BasicWeblisketSession.jvm_setTimeout_1 <- function(this, value) {
        JR.send(this$session, "jm_setAttribute_2", WeblisketSessionData.jstatic_TIMEOUT(), value)
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_setTimeout_1", BasicWeblisketSession.jvm_setTimeout_1)

BasicWeblisketSession.jvm_setStoreName_1 <- function(this, value) {
        JR.send(this$session, "jm_setAttribute_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), value)
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_setStoreName_1", BasicWeblisketSession.jvm_setStoreName_1)

BasicWeblisketSession.jvm_getWebAppPath_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", GLOBALS2.jstatic_WEBAPPPATH()))
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_getWebAppPath_0", BasicWeblisketSession.jvm_getWebAppPath_0)

BasicWeblisketSession.jvm_getUserName_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", UserData.jstatic_USERNAME()))
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_getUserName_0", BasicWeblisketSession.jvm_getUserName_0)

BasicWeblisketSession.jvm_getPassword_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", UserData.jstatic_PASSWORD()))
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_getPassword_0", BasicWeblisketSession.jvm_getPassword_0)

BasicWeblisketSession.jvm_getPaymentMethod_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", JR.toString(PaymentGatewayData.jstatic_NAME())))
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_getPaymentMethod_0", BasicWeblisketSession.jvm_getPaymentMethod_0)

BasicWeblisketSession.jvm_getAuthentication_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", WeblisketSessionData.jstatic_AUTHENTICATED()))
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_getAuthentication_0", BasicWeblisketSession.jvm_getAuthentication_0)

BasicWeblisketSession.jvm_getAttempts_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", WeblisketSessionData.jstatic_ATTEMPTS()))
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_getAttempts_0", BasicWeblisketSession.jvm_getAttempts_0)

BasicWeblisketSession.jvm_getTimeout_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", WeblisketSessionData.jstatic_TIMEOUT()))
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_getTimeout_0", BasicWeblisketSession.jvm_getTimeout_0)

BasicWeblisketSession.jvm_getStoreName_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")))
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_getStoreName_0", BasicWeblisketSession.jvm_getStoreName_0)

BasicWeblisketSession.jvm_setAuthenticated_1 <- function(this, value) {
        JR.send(this$session, "jm_setAttribute_2", WeblisketSessionData.jstatic_AUTHENTICATED(), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_STRING"))
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_setAuthenticated_1", BasicWeblisketSession.jvm_setAuthenticated_1)

BasicWeblisketSession.jvm_clear_0 <- function(this) {
        JR.send(this$session, "jm_removeAttribute_1", WeblisketSessionData.jstatic_AUTHENTICATED())
        JR.send(this$session, "jm_removeAttribute_1", WeblisketSessionData.jstatic_TIMEOUT())
        JR.send(this$session, "jm_removeAttribute_1", JR.toString(BasicUserRoleData.jstatic_NAME()))
        JR.send(this$session, "jm_removeAttribute_1", UserData.jstatic_USERNAME())
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_clear_0", BasicWeblisketSession.jvm_clear_0)

BasicWeblisketSession.jvm_getCreationTime_0 <- function(this) {
        return(JR.send(this$session, "jm_getCreationTime_0"))
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_getCreationTime_0", BasicWeblisketSession.jvm_getCreationTime_0)

BasicWeblisketSession.jvm_getLastAccessedTime_0 <- function(this) {
        lastAccessedTime <- JR.send(this$session, "jm_getLastAccessedTime_0")
        return(lastAccessedTime)
}
JR.defineMethod(BasicWeblisketSession.jclass, "jm_getLastAccessedTime_0", BasicWeblisketSession.jvm_getLastAccessedTime_0)



