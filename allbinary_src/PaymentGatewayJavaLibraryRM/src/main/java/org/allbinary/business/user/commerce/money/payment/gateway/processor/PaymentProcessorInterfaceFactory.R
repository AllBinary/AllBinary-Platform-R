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
# package org.allbinary.business.user.commerce.money.payment.gateway.processor

PaymentProcessorInterfaceFactory.jclass <- JR.newClass("PaymentProcessorInterfaceFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PaymentProcessorInterfaceFactory.jcell_instance <- NULL
PaymentProcessorInterfaceFactory.jclinitDone <- FALSE
PaymentProcessorInterfaceFactory.jclinit <- function() {
    if (!PaymentProcessorInterfaceFactory.jclinitDone) {
        PaymentProcessorInterfaceFactory.jclinitDone <<- TRUE
        PaymentProcessorInterfaceFactory.jcell_instance <<- PaymentProcessorInterfaceFactory.jnew_0()
    }
    invisible(NULL)
}
PaymentProcessorInterfaceFactory.jstatic_instance <- function() { PaymentProcessorInterfaceFactory.jclinit(); PaymentProcessorInterfaceFactory.jcell_instance }
PaymentProcessorInterfaceFactory.jsetstatic_instance <- function(jvalue) { PaymentProcessorInterfaceFactory.jclinit(); PaymentProcessorInterfaceFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PaymentProcessorInterfaceFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PaymentProcessorInterfaceFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentProcessorInterfaceFactory.jfields(this)
    invisible(this)
}
PaymentProcessorInterfaceFactory.jnew_0 <- function() { this <- JR.newObject(PaymentProcessorInterfaceFactory.jclass); PaymentProcessorInterfaceFactory.jinit_0(this); this }

PaymentProcessorInterfaceFactory.jm_getInstance_0 <- function() {
        return(PaymentProcessorInterfaceFactory.jstatic_instance())
}

PaymentProcessorInterfaceFactory.jvm_getInstance_1 <- function(this, transformInfoInterface) {
        jcaught1 <- tryCatch({
            paymentTransactionInterface <- JR.send(PaymentTransactionInterfaceRequestFactory.jm_getInstance_0(), "jm_getInstance_1", transformInfoInterface)
            gatewayName <- JR.send(JR.send(paymentTransactionInterface, "jm_getOrderHistory_0"), "jm_getPaymentMethod_0")
            if (!JR.send(StringValidationUtil.jm_getInstance_0(), "jm_isEmpty_1", gatewayName)) {
                paymentType <- JR.send(PaymentTypeUtil.jm_getInstance_0(), "jm_get_1", gatewayName)
                paymentProcessorInterfaceFactoryInterface <- JR.send(paymentType, "jm_getPaymentProcessorInterfaceFactoryInterface_0")
                return(JR.send(paymentProcessorInterfaceFactoryInterface, "jm_getInstance_2", transformInfoInterface, paymentTransactionInterface))
            }
            JR.throw(Exception.jnew_1("Error Getting PaymentProcessorInterface"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "PAYMENTERROR"))) {
                commonStrings <- CommonStrings.jm_getInstance_0()
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentProcessorInterfaceFactory.jclass, "jm_getInstance_1", PaymentProcessorInterfaceFactory.jvm_getInstance_1)



