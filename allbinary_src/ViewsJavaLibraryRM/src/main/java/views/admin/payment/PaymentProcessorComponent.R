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
# package views.admin.payment

PaymentProcessorComponent.jclass <- JR.newClass("PaymentProcessorComponent", function() HttpStoreComponentView.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PaymentProcessorComponent.jclinitDone <- FALSE
PaymentProcessorComponent.jclinit <- function() {
    if (!PaymentProcessorComponent.jclinitDone) {
        PaymentProcessorComponent.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentProcessorComponent.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PaymentProcessorComponent.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        PaymentProcessorComponent.jfields(this)
    invisible(this)
}
PaymentProcessorComponent.jnew_1 <- function(jp1) { this <- JR.newObject(PaymentProcessorComponent.jclass); PaymentProcessorComponent.jinit_1(this, jp1); this }

PaymentProcessorComponent.jvm_addDomNodeInterfaces_0 <- function(this) {
        paymentProcessorInterface <- JR.send(PaymentProcessorInterfaceFactory.jm_getInstance_0(), "jm_getInstance_1", JR.send(this, "jm_getTransformInfoInterface_0"))
        JR.send(paymentProcessorInterface, "jm_process_0")
        httpTransformInfoInterface <- JR.send(this, "jm_getTransformInfoInterface_0")
        JR.send(JR.send(httpTransformInfoInterface, "jm_getWeblisketSession_0"), "jm_removeBasket_0")
        JR.send(this, "jm_addDomNodeInterface_1", paymentProcessorInterface)
}
JR.defineMethod(PaymentProcessorComponent.jclass, "jm_addDomNodeInterfaces_0", PaymentProcessorComponent.jvm_addDomNodeInterfaces_0)

PaymentProcessorComponent.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(PaymentProcessorComponent.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "VIEWERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentProcessorComponent.jclass, "jm_view_0", PaymentProcessorComponent.jvm_view_0)



