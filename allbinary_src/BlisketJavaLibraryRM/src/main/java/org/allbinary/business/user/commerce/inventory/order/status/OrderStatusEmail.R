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
# package org.allbinary.business.user.commerce.inventory.order.status

OrderStatusEmail.jclass <- JR.newClass("OrderStatusEmail", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL, abeClientInformation = NULL, orderHistory = NULL, storeFrontInterface = NULL, user = NULL), FALSE)
OrderStatusEmail.jclinitDone <- FALSE
OrderStatusEmail.jclinit <- function() {
    if (!OrderStatusEmail.jclinitDone) {
        OrderStatusEmail.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderStatusEmail.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

OrderStatusEmail.jinit_2 <- function(this, abeClientInformation, orderHistory) {
    JObject.jinit_0(this)
    OrderStatusEmail.jfields(this)
        this$abeClientInformation <- abeClientInformation
        this$orderHistory <- orderHistory
        storeName <- JR.send(orderHistory, "jm_getStoreName_0")
        this$storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(storeName)
        this$user <- JR.send(UserEntityFactory.jm_getInstance_0(), "jm_getUser_1", JR.send(orderHistory, "jm_getUserName_0"))
    invisible(this)
}
OrderStatusEmail.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(OrderStatusEmail.jclass); OrderStatusEmail.jinit_2(this, jp1, jp2); this }

OrderStatusEmail.jvm_process_0 <- function(this) {
        JR.send(this, "jm_notifyStoreAdmin_0")
        JR.send(this, "jm_notifyUser_0")
}
JR.defineMethod(OrderStatusEmail.jclass, "jm_process_0", OrderStatusEmail.jvm_process_0)

OrderStatusEmail.jvm_notifyStoreAdmin_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", "Order Email", this, "emailStoreAdmin")
            }
            adminEmailSubject <- JR.concat(JR.str(JR.concat("Order ", JR.str(JR.send(this$orderHistory, "jm_getStatus_0")))), " Attempt")
            adminEmailTextBody <- JR.concat(JR.str(JR.concat(JR.str(JR.concat("Order attempt: ", JR.str(JR.send(this$orderHistory, "jm_getId_0")))), " Preprocessing by: ")), JR.str(JR.send(this$user, "jm_getUserName_0")))
            adminBasicEmailInfo <- AdminEmailInfo.jnew_2(adminEmailSubject, adminEmailTextBody)
            storeAdminBasicEmailInfo <- StoreEmailInfo.jnew_3(this$storeFrontInterface, adminEmailSubject, adminEmailTextBody)
            storeAdminEmailInfo <- EmailInfo.jnew_1(storeAdminBasicEmailInfo)
            adminEmailInfo <- EmailInfo.jnew_1(adminBasicEmailInfo)
            userEmailEventNameData <- UserEmailEventNameData.jm_getInstance_1(JR.send(this$orderHistory, "jm_getStatus_0"))
            adminUserEmailEventHandler <- JR.send(AdminUserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_2", this$abeClientInformation, userEmailEventNameData)
            storeAdminUserEmailEventHandler <- JR.send(StoreAdminUserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_3", userEmailEventNameData, this$abeClientInformation, this$storeFrontInterface)
            JR.send(storeAdminUserEmailEventHandler, "jm_receiveEmailInfo_2", userEmailEventNameData, storeAdminEmailInfo)
            JR.send(adminUserEmailEventHandler, "jm_receiveEmailInfo_2", userEmailEventNameData, adminEmailInfo)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "emailAdmin", e)
            }
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderStatusEmail.jclass, "jm_notifyStoreAdmin_0", OrderStatusEmail.jvm_notifyStoreAdmin_0)

OrderStatusEmail.jvm_notifyUser_0 <- function(this) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGING"))) {
                JR.send(this$logUtil, "jm_putF_3", "Email User", this, "notifyUser()")
            }
            subject <- JR.concat(JR.str(JR.concat("Order ", JR.str(JR.send(this$orderHistory, "jm_getStatus_0")))), " Attempt")
            textBody <- JR.concat(JR.str(JR.concat(JR.str(JR.concat("Order attempt: ", JR.str(JR.send(this$orderHistory, "jm_getId_0")))), " Preprocessing by: ")), JR.str(JR.send(this$user, "jm_getUserName_0")))
            basicEmailInfo <- StoreEmailInfo.jnew_3(this$storeFrontInterface, subject, textBody)
            emailInfo <- EmailInfo.jnew_1(basicEmailInfo)
            userEmailEventNameData <- UserEmailEventNameData.jm_getInstance_1(JR.send(this$orderHistory, "jm_getStatus_0"))
            userEmailEventHandler <- JR.send(UserEmailEventHandlerSingletons.jm_getInstance_0(), "jm_getInstance_3", this$abeClientInformation, userEmailEventNameData, this$user)
            JR.send(userEmailEventHandler, "jm_receiveEmailInfo_2", userEmailEventNameData, emailInfo)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "EMAILLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "notifyUser", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(OrderStatusEmail.jclass, "jm_notifyUser_0", OrderStatusEmail.jvm_notifyUser_0)



