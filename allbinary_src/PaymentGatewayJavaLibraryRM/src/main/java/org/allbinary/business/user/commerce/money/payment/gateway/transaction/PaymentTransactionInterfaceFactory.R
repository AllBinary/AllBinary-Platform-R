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

PaymentTransactionInterfaceFactory.jclass <- JR.newClass("PaymentTransactionInterfaceFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PaymentTransactionInterfaceFactory.jcell_instance <- NULL
PaymentTransactionInterfaceFactory.jclinitDone <- FALSE
PaymentTransactionInterfaceFactory.jclinit <- function() {
    if (!PaymentTransactionInterfaceFactory.jclinitDone) {
        PaymentTransactionInterfaceFactory.jclinitDone <<- TRUE
        PaymentTransactionInterfaceFactory.jcell_instance <<- PaymentTransactionInterfaceFactory.jnew_0()
    }
    invisible(NULL)
}
PaymentTransactionInterfaceFactory.jstatic_instance <- function() { PaymentTransactionInterfaceFactory.jclinit(); PaymentTransactionInterfaceFactory.jcell_instance }
PaymentTransactionInterfaceFactory.jsetstatic_instance <- function(jvalue) { PaymentTransactionInterfaceFactory.jclinit(); PaymentTransactionInterfaceFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PaymentTransactionInterfaceFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PaymentTransactionInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentTransactionInterfaceFactory.jfields(this)
    invisible(this)
}
PaymentTransactionInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(PaymentTransactionInterfaceFactory.jclass); PaymentTransactionInterfaceFactory.jinit_0(this); this }

PaymentTransactionInterfaceFactory.jm_getInstance_0 <- function() {
        return(PaymentTransactionInterfaceFactory.jstatic_instance())
}

PaymentTransactionInterfaceFactory.jvm_getInstance_1 <- function(this, orderReview) {
        jcaught1 <- tryCatch({
            gatewayName <- JR.send(orderReview, "jm_getPaymentMethod_0")
            if (!is.null(gatewayName)) {
                paymentType <- JR.send(PaymentTypeUtil.jm_getInstance_0(), "jm_get_1", gatewayName)
                paymentTransactionInterfaceFactoryInterface <- JR.send(paymentType, "jm_getPaymentTransactionInterfaceFactoryInterface_0")
                paymentTransactionInterface <- JR.send(paymentTransactionInterfaceFactoryInterface, "jm_getInstance_1", orderReview)
                return(paymentTransactionInterface)
            }
            JR.throw(Exception.jnew_1(JR.concat(JR.str(JR.concat("Failed to create PaymentTransactionInterface: ", "GatewayName is: ")), JR.str(gatewayName))))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PAYMENTERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", "Failed to generate test data", this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentTransactionInterfaceFactory.jclass, "jm_getInstance_1", PaymentTransactionInterfaceFactory.jvm_getInstance_1)



