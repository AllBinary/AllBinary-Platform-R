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
# package org.allbinary.business.user.commerce.money.payment.gateway.transaction

PaymentTransactionInterfaceRequestFactory.jclass <- JR.newClass("PaymentTransactionInterfaceRequestFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL, commonStrings = NULL), FALSE)
PaymentTransactionInterfaceRequestFactory.jcell_instance <- NULL
PaymentTransactionInterfaceRequestFactory.jclinitDone <- FALSE
PaymentTransactionInterfaceRequestFactory.jclinit <- function() {
    if (!PaymentTransactionInterfaceRequestFactory.jclinitDone) {
        PaymentTransactionInterfaceRequestFactory.jclinitDone <<- TRUE
        PaymentTransactionInterfaceRequestFactory.jcell_instance <<- PaymentTransactionInterfaceRequestFactory.jnew_0()
    }
    invisible(NULL)
}
PaymentTransactionInterfaceRequestFactory.jstatic_instance <- function() { PaymentTransactionInterfaceRequestFactory.jclinit(); PaymentTransactionInterfaceRequestFactory.jcell_instance }
PaymentTransactionInterfaceRequestFactory.jsetstatic_instance <- function(jvalue) { PaymentTransactionInterfaceRequestFactory.jclinit(); PaymentTransactionInterfaceRequestFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PaymentTransactionInterfaceRequestFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
}

PaymentTransactionInterfaceRequestFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentTransactionInterfaceRequestFactory.jfields(this)
    invisible(this)
}
PaymentTransactionInterfaceRequestFactory.jnew_0 <- function() { this <- JR.newObject(PaymentTransactionInterfaceRequestFactory.jclass); PaymentTransactionInterfaceRequestFactory.jinit_0(this); this }

PaymentTransactionInterfaceRequestFactory.jm_getInstance_0 <- function() {
        return(PaymentTransactionInterfaceRequestFactory.jstatic_instance())
}

PaymentTransactionInterfaceRequestFactory.jvm_getInstance_1 <- function(this, transformInfoInterface) {
        jcaught1 <- tryCatch({
            httpTransformInfoInterface <- transformInfoInterface
            pageContext <- JR.send(httpTransformInfoInterface, "jm_getPageContext_0")
            httpServletRequest <- JR.send(pageContext, "jm_getRequest_0")
            command <- JR.send(httpServletRequest, "jm_getParameter_1", GLOBALS2.jstatic_ADMINCOMMAND())
            if (!is.null(command) && JR.compareTo(command, GLOBALS2.jstatic_AUTHORIZEFORMEVALBODYONERROR()) == 0) {
                return(JR.send(this, "jm_generateFromTestData_1", transformInfoInterface))
            } else {
                propertiesHashMap <- JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0")
                weblisketSession <- WeblisketSession.jnew_2(propertiesHashMap, pageContext)
                storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(weblisketSession, "jm_getStoreName_0"))
                order <- JR.send(weblisketSession, "jm_getOrder_0")
                orderId <- JR.send(order, "jm_getId_0")
                orderHistoryEntityInterface <- OrderHistoryEntityFactory.jm_getInstance_0()
                orderReview <- JR.send(orderHistoryEntityInterface, "jm_getOrder_1", orderId)
                orderPaymentInfo <- JR.send(orderReview, "jm_getPaymentInfo_0")
                JR.send(orderPaymentInfo, "jm_setTransactionType_1", JR.toString(JR.get(TransactionTypeFactory.jm_getInstance_0(), "SALE")))
                JR.send(orderPaymentInfo, "jm_setTenderType_1", JR.toString(JR.get(TenderTypeFactory.jm_getInstance_0(), "CREDITCARD")))
                JR.send(orderReview, "jm_setPaymentInfo_1", orderPaymentInfo)
                if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PAYMENT"))) {
                    JR.send(this$logUtil, "jm_putF_3", JR.send(orderReview, "jm_getId_0"), this, "getPaymentTransactionInterface()")
                }
                paymentTransactionInterface <- JR.send(PaymentTransactionInterfaceFactory.jm_getInstance_0(), "jm_getInstance_1", orderReview)
                return(paymentTransactionInterface)
            }
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PAYMENTERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "getPaymentTransactionInterface()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentTransactionInterfaceRequestFactory.jclass, "jm_getInstance_1", PaymentTransactionInterfaceRequestFactory.jvm_getInstance_1)

PaymentTransactionInterfaceRequestFactory.jvm_generateFromTestData_1 <- function(this, transformInfoInterface) {
        jcaught1 <- tryCatch({
            httpTransformInfoInterface <- transformInfoInterface
            propertiesHashMap <- JR.send(httpTransformInfoInterface, "jm_getPropertiesHashMap_0")
            pageContext <- JR.send(httpTransformInfoInterface, "jm_getPageContext_0")
            weblisketSession <- WeblisketSession.jnew_2(propertiesHashMap, pageContext)
            storeFrontInterface <- StoreFrontFactory.jm_getInstance_1(JR.send(weblisketSession, "jm_getStoreName_0"))
            httpServletRequest <- JR.send(pageContext, "jm_getRequest_0")
            gatewayName <- JR.send(weblisketSession, "jm_getPaymentMethod_0")
            if (JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", gatewayName)) {
                gatewayName <- JR.send(httpServletRequest, "jm_getParameter_1", JR.toString(PaymentGatewayData.jstatic_NAME()))
            }
            transactionType <- JR.send(httpServletRequest, "jm_getParameter_1", PaymentData.jstatic_TRANSACTIONTYPE())
            tenderType <- JR.send(httpServletRequest, "jm_getParameter_1", PaymentData.jstatic_TENDERTYPE())
            payment <- Payment.jnew_0()
            JR.send(payment, "jm_setTransactionType_1", transactionType)
            JR.send(payment, "jm_setTenderType_1", tenderType)
            orderReview <- OrderHistory.jnew_1(Basket.jnew_0())
            JR.send(orderReview, "jm_setStoreName_1", JR.send(storeFrontInterface, "jm_getName_0"))
            JR.send(orderReview, "jm_setPaymentMethod_1", gatewayName)
            JR.send(orderReview, "jm_setUserName_1", "testing")
            orderId <- JR.send(httpServletRequest, "jm_getParameter_1", "orderNumber")
            if (is.null(orderId) || JR.compareTo(orderId, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")) == 0) {
                orderId <- JR.send(OrderIdGenerator.jnew_0(), "jm_getNext_0")
                JR.send(orderReview, "jm_setId_1", orderId)
                account <- JR.send(httpServletRequest, "jm_getParameter_1", "account")
                expirationDate <- JR.send(httpServletRequest, "jm_getParameter_1", "expirationDate")
                checkNumber <- JR.send(httpServletRequest, "jm_getParameter_1", "checkNumber")
                driversLicense <- JR.send(httpServletRequest, "jm_getParameter_1", "driversLicense")
                magneticInkCheckReader <- JR.send(httpServletRequest, "jm_getParameter_1", "magneticInkCheckReader")
                aba <- JR.send(httpServletRequest, "jm_getParameter_1", "aba")
                accountType <- JR.send(httpServletRequest, "jm_getParameter_1", "accountType")
                name <- JR.send(httpServletRequest, "jm_getParameter_1", "name")
                JR.send(payment, "jm_setName_1", name)
                JR.send(payment, "jm_setNumber_1", account)
                JR.send(payment, "jm_setExpiration_1", expirationDate)
                JR.send(payment, "jm_setCheckNumber_1", checkNumber)
                JR.send(payment, "jm_setDriversLicense_1", driversLicense)
                JR.send(payment, "jm_setMagneticInkCheckReader_1", magneticInkCheckReader)
                JR.send(payment, "jm_setAba_1", aba)
                JR.send(payment, "jm_setAccountType_1", accountType)
                street <- JR.send(httpServletRequest, "jm_getParameter_1", "street")
                city <- JR.send(httpServletRequest, "jm_getParameter_1", "city")
                state <- JR.send(httpServletRequest, "jm_getParameter_1", "state")
                zip <- JR.send(httpServletRequest, "jm_getParameter_1", "zip")
                streetAddress <- StreetAddress.jnew_0()
                JR.send(streetAddress, "jm_setName_1", name)
                JR.send(streetAddress, "jm_setStreet_1", street)
                JR.send(streetAddress, "jm_setCity_1", city)
                JR.send(streetAddress, "jm_setState_1", state)
                JR.send(streetAddress, "jm_setCode_1", zip)
                email <- JR.send(httpServletRequest, "jm_getParameter_1", "email")
                amount <- JR.send(httpServletRequest, "jm_getParameter_1", "amount")
                JR.send(orderReview, "jm_setTotal_1", Money.jnew_1(amount))
                JR.send(orderReview, "jm_setBillingAddress_1", streetAddress)
            } else {
                JR.send(orderReview, "jm_setId_1", orderId)
            }
            JR.send(orderReview, "jm_setPaymentInfo_1", payment)
            paymentTransactionInterface <- JR.send(PaymentTransactionInterfaceFactory.jm_getInstance_0(), "jm_getInstance_1", orderReview)
            return(paymentTransactionInterface)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PAYMENTERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "generatePaymentTransactionInterfaceFromTestData()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentTransactionInterfaceRequestFactory.jclass, "jm_generateFromTestData_1", PaymentTransactionInterfaceRequestFactory.jvm_generateFromTestData_1)



