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
# package org.allbinary.business.user.commerce.money.payment.gateway

PaymentGatewayView.jclass <- JR.newClass("PaymentGatewayView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, commonStrings = NULL, paymentGatewayInterface = NULL), FALSE)
PaymentGatewayView.jclinitDone <- FALSE
PaymentGatewayView.jclinit <- function() {
    if (!PaymentGatewayView.jclinitDone) {
        PaymentGatewayView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewayView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    this$commonStrings <- CommonStrings.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

PaymentGatewayView.jinit_1 <- function(this, paymentGatewayInterface) {
    JObject.jinit_0(this)
    PaymentGatewayView.jfields(this)
        this$paymentGatewayInterface <- paymentGatewayInterface
    invisible(this)
}
PaymentGatewayView.jnew_1 <- function(jp1) { this <- JR.newObject(PaymentGatewayView.jclass); PaymentGatewayView.jinit_1(this, jp1); this }

PaymentGatewayView.jvm_getPaymentGatewayInterface_0 <- function(this) {
        return(this$paymentGatewayInterface)
}
JR.defineMethod(PaymentGatewayView.jclass, "jm_getPaymentGatewayInterface_0", PaymentGatewayView.jvm_getPaymentGatewayInterface_0)

PaymentGatewayView.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        return(hashMap)
}
JR.defineMethod(PaymentGatewayView.jclass, "jm_toHashMap_0", PaymentGatewayView.jvm_toHashMap_0)

PaymentGatewayView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEW"))) {
                JR.send(this$logUtil, "jm_putF_3", JR.get(this$commonStrings, "START"), this, "toXmlNode")
            }
            hashMap <- JR.send(PaymentGatewayMapping.jnew_1(this$paymentGatewayInterface), "jm_toHashMap_0")
            JR.send(hashMap, "jm_putAll_1", JR.send(this, "jm_toHashMap_0"))
            paymentGatewayNode <- ModDomHelper.jm_createNodeWithValueNodes_3(document, JR.toString(PaymentGatewayData.jstatic_NAME()), hashMap)
            return(paymentGatewayNode)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XSLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "toXmlNode", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayView.jclass, "jm_toXmlNode_1", PaymentGatewayView.jvm_toXmlNode_1)



