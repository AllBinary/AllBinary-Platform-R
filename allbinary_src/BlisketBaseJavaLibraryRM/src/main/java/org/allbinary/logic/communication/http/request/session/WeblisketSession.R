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

WeblisketSession.jclass <- JR.newClass("WeblisketSession", function() JObject.jclass, function() list(WeblisketSessionInterface.jclass),
    list(session = NULL), FALSE)
WeblisketSession.jclinitDone <- FALSE
WeblisketSession.jclinit <- function() {
    if (!WeblisketSession.jclinitDone) {
        WeblisketSession.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WeblisketSession.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

WeblisketSession.jinit_2 <- function(this, jp1, jp2) {
    invisible(this)
}
WeblisketSession.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(WeblisketSession.jclass); WeblisketSession.jinit_2(this, jp1, jp2); this }

WeblisketSession.jvm_getId_0 <- function(this) {
        return(JR.send(this$session, "jm_getId_0"))
}
JR.defineMethod(WeblisketSession.jclass, "jm_getId_0", WeblisketSession.jvm_getId_0)

WeblisketSession.jvm_setPassword_1 <- function(this, password) {
        JR.send(this$session, "jm_setAttribute_2", UserData.jstatic_PASSWORD(), password)
}
JR.defineMethod(WeblisketSession.jclass, "jm_setPassword_1", WeblisketSession.jvm_setPassword_1)

WeblisketSession.jvm_setUserName_1 <- function(this, userName) {
        JR.send(this$session, "jm_setAttribute_2", UserData.jstatic_USERNAME(), userName)
}
JR.defineMethod(WeblisketSession.jclass, "jm_setUserName_1", WeblisketSession.jvm_setUserName_1)

WeblisketSession.jvm_setPaymentMethod_1 <- function(this, value) {
        JR.send(this$session, "jm_setAttribute_2", JR.toString(PaymentGatewayData.jstatic_NAME()), value)
}
JR.defineMethod(WeblisketSession.jclass, "jm_setPaymentMethod_1", WeblisketSession.jvm_setPaymentMethod_1)

WeblisketSession.jvm_setAuthenticated_0 <- function(this) {
        JR.send(this$session, "jm_setAttribute_2", WeblisketSessionData.jstatic_AUTHENTICATED(), JR.get(BooleanFactory.jm_getInstance_0(), "TRUE_STRING"))
}
JR.defineMethod(WeblisketSession.jclass, "jm_setAuthenticated_0", WeblisketSession.jvm_setAuthenticated_0)

WeblisketSession.jvm_setRole_1 <- function(this, aRole) {
        JR.send(this$session, "jm_setAttribute_2", JR.toString(UserRoleData.jstatic_NAME()), aRole)
}
JR.defineMethod(WeblisketSession.jclass, "jm_setRole_1", WeblisketSession.jvm_setRole_1)

WeblisketSession.jvm_setAttempts_1 <- function(this, value) {
        JR.send(this$session, "jm_setAttribute_2", WeblisketSessionData.jstatic_ATTEMPTS(), value)
}
JR.defineMethod(WeblisketSession.jclass, "jm_setAttempts_1", WeblisketSession.jvm_setAttempts_1)

WeblisketSession.jvm_setTimeout_1 <- function(this, value) {
        JR.send(this$session, "jm_setAttribute_2", WeblisketSessionData.jstatic_TIMEOUT(), value)
}
JR.defineMethod(WeblisketSession.jclass, "jm_setTimeout_1", WeblisketSession.jvm_setTimeout_1)

WeblisketSession.jvm_setStoreName_1 <- function(this, value) {
        JR.send(this$session, "jm_setAttribute_2", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"), value)
}
JR.defineMethod(WeblisketSession.jclass, "jm_setStoreName_1", WeblisketSession.jvm_setStoreName_1)

WeblisketSession.jvm_getWebAppPath_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", GLOBALS2.jstatic_WEBAPPPATH()))
}
JR.defineMethod(WeblisketSession.jclass, "jm_getWebAppPath_0", WeblisketSession.jvm_getWebAppPath_0)

WeblisketSession.jvm_getUserName_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", UserData.jstatic_USERNAME()))
}
JR.defineMethod(WeblisketSession.jclass, "jm_getUserName_0", WeblisketSession.jvm_getUserName_0)

WeblisketSession.jvm_getPassword_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", UserData.jstatic_PASSWORD()))
}
JR.defineMethod(WeblisketSession.jclass, "jm_getPassword_0", WeblisketSession.jvm_getPassword_0)

WeblisketSession.jvm_getPaymentMethod_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", JR.toString(PaymentGatewayData.jstatic_NAME())))
}
JR.defineMethod(WeblisketSession.jclass, "jm_getPaymentMethod_0", WeblisketSession.jvm_getPaymentMethod_0)

WeblisketSession.jvm_getAuthentication_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", WeblisketSessionData.jstatic_AUTHENTICATED()))
}
JR.defineMethod(WeblisketSession.jclass, "jm_getAuthentication_0", WeblisketSession.jvm_getAuthentication_0)

WeblisketSession.jvm_getAttempts_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", WeblisketSessionData.jstatic_ATTEMPTS()))
}
JR.defineMethod(WeblisketSession.jclass, "jm_getAttempts_0", WeblisketSession.jvm_getAttempts_0)

WeblisketSession.jvm_getTimeout_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", WeblisketSessionData.jstatic_TIMEOUT()))
}
JR.defineMethod(WeblisketSession.jclass, "jm_getTimeout_0", WeblisketSession.jvm_getTimeout_0)

WeblisketSession.jvm_getStoreName_0 <- function(this) {
        return(JR.send(this$session, "jm_getAttribute_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME")))
}
JR.defineMethod(WeblisketSession.jclass, "jm_getStoreName_0", WeblisketSession.jvm_getStoreName_0)

WeblisketSession.jvm_getRole_0 <- function(this) {
        userRole <- JR.send(this$session, "jm_getAttribute_1", JR.toString(UserRoleData.jstatic_NAME()))
        if (!is.null(userRole)) {
            return(UserRoleB.jm_getRole_1(JR.send(JR.send(userRole, "jm_getBasicUserRole_0"), "jm_getRole_0")))
        } else {
            return(NULL)
        }
}
JR.defineMethod(WeblisketSession.jclass, "jm_getRole_0", WeblisketSession.jvm_getRole_0)

WeblisketSession.jvm_getOrder_0 <- function(this) {
        storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(this, "jm_getStoreName_0"))
        basketName <- JR.send(storeFrontInterface, "jm_getBasketName_0")
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", basketName)) {
            orderInterface <- JR.send(this$session, "jm_getAttribute_1", basketName)
            if (is.null(orderInterface)) {
                orderInterface <- Order.jnew_1(Basket.jnew_0())
            }
            JR.send(this$session, "jm_setAttribute_2", basketName, orderInterface)
            return(orderInterface)
        } else {
            JR.throw(Exception.jnew_1("Basket Name Not Found"))
        }
}
JR.defineMethod(WeblisketSession.jclass, "jm_getOrder_0", WeblisketSession.jvm_getOrder_0)

WeblisketSession.jvm_setAuthenticated_1 <- function(this, value) {
        JR.send(this$session, "jm_setAttribute_2", WeblisketSessionData.jstatic_AUTHENTICATED(), JR.get(BooleanFactory.jm_getInstance_0(), "FALSE_STRING"))
}
JR.defineMethod(WeblisketSession.jclass, "jm_setAuthenticated_1", WeblisketSession.jvm_setAuthenticated_1)

WeblisketSession.jvm_clear_0 <- function(this) {
        JR.send(this$session, "jm_removeAttribute_1", WeblisketSessionData.jstatic_AUTHENTICATED())
        JR.send(this$session, "jm_removeAttribute_1", WeblisketSessionData.jstatic_TIMEOUT())
        JR.send(this$session, "jm_removeAttribute_1", JR.toString(UserRoleData.jstatic_NAME()))
        JR.send(this$session, "jm_removeAttribute_1", UserData.jstatic_USERNAME())
}
JR.defineMethod(WeblisketSession.jclass, "jm_clear_0", WeblisketSession.jvm_clear_0)

WeblisketSession.jvm_getCreationTime_0 <- function(this) {
        return(JR.send(this$session, "jm_getCreationTime_0"))
}
JR.defineMethod(WeblisketSession.jclass, "jm_getCreationTime_0", WeblisketSession.jvm_getCreationTime_0)

WeblisketSession.jvm_getLastAccessedTime_0 <- function(this) {
        return(JR.send(this$session, "jm_getLastAccessedTime_0"))
}
JR.defineMethod(WeblisketSession.jclass, "jm_getLastAccessedTime_0", WeblisketSession.jvm_getLastAccessedTime_0)

WeblisketSession.jvm_removeBasket_0 <- function(this) {
        storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(this, "jm_getStoreName_0"))
        basketName <- JR.send(storeFrontInterface, "jm_getBasketName_0")
        if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", basketName)) {
            JR.send(this$session, "jm_removeAttribute_1", basketName)
        }
}
JR.defineMethod(WeblisketSession.jclass, "jm_removeBasket_0", WeblisketSession.jvm_removeBasket_0)



