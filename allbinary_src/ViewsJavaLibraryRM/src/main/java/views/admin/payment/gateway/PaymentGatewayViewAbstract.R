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
# package views.admin.payment.gateway

PaymentGatewayViewAbstract.jclass <- JR.newClass("PaymentGatewayViewAbstract", function() TransformInfoHttpComposite.jclass, function() list(),
    list(paymentGatewayPrimaryKey = NULL), FALSE)
PaymentGatewayViewAbstract.jclinitDone <- FALSE
PaymentGatewayViewAbstract.jclinit <- function() {
    if (!PaymentGatewayViewAbstract.jclinitDone) {
        PaymentGatewayViewAbstract.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewayViewAbstract.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

PaymentGatewayViewAbstract.jinit_1 <- function(this, transformInfoInterface) {
        TransformInfoHttpComposite.jinit_1(this, transformInfoInterface)
        PaymentGatewayViewAbstract.jfields(this)
        JR.send(this, "jm_getFormData_1", JR.send(JR.send(this, "jm_getPageContext_0"), "jm_getRequest_0"))
    invisible(this)
}
PaymentGatewayViewAbstract.jnew_1 <- function(jp1) { this <- JR.newObject(PaymentGatewayViewAbstract.jclass); PaymentGatewayViewAbstract.jinit_1(this, jp1); this }

PaymentGatewayViewAbstract.jvm_getFormData_1 <- function(this, request) {
        storeName <- JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getStoreName_0")
        gatewayName <- JR.send(request, "jm_getParameter_1", JR.toString(PaymentGatewayData.jstatic_NAME()))
        JR.send(this, "jm_setPaymentGatewayPrimaryKey_1", PaymentGatewayPrimaryKey.jnew_2(storeName, gatewayName))
}
JR.defineMethod(PaymentGatewayViewAbstract.jclass, "jm_getFormData_1", PaymentGatewayViewAbstract.jvm_getFormData_1)

PaymentGatewayViewAbstract.jvm_getPaymentGatewayPrimaryKey_0 <- function(this) {
        return(this$paymentGatewayPrimaryKey)
}
JR.defineMethod(PaymentGatewayViewAbstract.jclass, "jm_getPaymentGatewayPrimaryKey_0", PaymentGatewayViewAbstract.jvm_getPaymentGatewayPrimaryKey_0)

PaymentGatewayViewAbstract.jvm_setPaymentGatewayPrimaryKey_1 <- function(this, paymentGatewayPrimaryKey) {
        this$paymentGatewayPrimaryKey <- paymentGatewayPrimaryKey
}
JR.defineMethod(PaymentGatewayViewAbstract.jclass, "jm_setPaymentGatewayPrimaryKey_1", PaymentGatewayViewAbstract.jvm_setPaymentGatewayPrimaryKey_1)



