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

PaymentGatewayComponent.jclass <- JR.newClass("PaymentGatewayComponent", function() HttpStoreComponentView.jclass, function() list(),
    list(logUtil = NULL, paymentGatewayInterface = NULL), FALSE)
PaymentGatewayComponent.jclinitDone <- FALSE
PaymentGatewayComponent.jclinit <- function() {
    if (!PaymentGatewayComponent.jclinitDone) {
        PaymentGatewayComponent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewayComponent.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

PaymentGatewayComponent.jinit_2 <- function(this, transformInfoInterface, paymentGatewayInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        PaymentGatewayComponent.jfields(this)
        this$paymentGatewayInterface <- paymentGatewayInterface
    invisible(this)
}
PaymentGatewayComponent.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PaymentGatewayComponent.jclass); PaymentGatewayComponent.jinit_2(this, jp1, jp2); this }

PaymentGatewayComponent.jvm_addDomNodeInterfaces_0 <- function(this) {
        paymentType <- JR.send(BasicPaymentTypeUtil.jm_getInstance_0(), "jm_get_1", JR.send(this$paymentGatewayInterface, "jm_getName_0"))
        paymentGatewayDomNodeFactoryInterface <- JR.send(paymentType, "jm_getPaymentGatewayDomNodeFactoryInterface_0")
        domNodeInterface <- JR.send(paymentGatewayDomNodeFactoryInterface, "jm_getInstance_1", this$paymentGatewayInterface)
        JR.send(this, "jm_addDomNodeInterface_1", domNodeInterface)
}
JR.defineMethod(PaymentGatewayComponent.jclass, "jm_addDomNodeInterfaces_0", PaymentGatewayComponent.jvm_addDomNodeInterfaces_0)

PaymentGatewayComponent.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(PaymentGatewayComponent.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to view payment gateway"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewayComponent.jclass, "jm_view_0", PaymentGatewayComponent.jvm_view_0)



