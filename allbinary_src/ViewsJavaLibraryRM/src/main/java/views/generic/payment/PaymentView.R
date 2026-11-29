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
# package views.generic.payment

PaymentView.jclass <- JR.newClass("PaymentView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL), FALSE)
PaymentView.jclinitDone <- FALSE
PaymentView.jclinit <- function() {
    if (!PaymentView.jclinitDone) {
        PaymentView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PaymentView.jinit_1 <- function(this, transformInfoInterface) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        PaymentView.jfields(this)
    invisible(this)
}
PaymentView.jnew_1 <- function(jp1) { this <- JR.newObject(PaymentView.jclass); PaymentView.jinit_1(this, jp1); this }

PaymentView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            paymentNode <- JR.send(document, "jm_createElement_1", PaymentData.jstatic_PAYMENT())
            JR.send(document, "jm_appendChild_1", paymentNode)
            paymentVector <- JR.send(JR.send(PaymentEntityFactory.jm_getInstance_0(), "jm_getPaymentEntityInstance_0"), "jm_get_1", JR.send(JR.send(this, "jm_getWeblisketSession_0"), "jm_getUserName_0"))
            size <- JR.send(paymentVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                payment <- JR.send(paymentVector, "jm_get_1", index)
                JR.send(paymentNode, "jm_appendChild_1", JR.send(payment, "jm_toXmlNode_1", document))
                    index <- JR.i32(index + 1)
                }
            }
            return(paymentNode)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "SQLLOGGING"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "toXmlNode", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentView.jclass, "jm_toXmlNode_1", PaymentView.jvm_toXmlNode_1)

PaymentView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(PaymentView.jclass, "jm_addDomNodeInterfaces_0", PaymentView.jvm_addDomNodeInterfaces_0)

PaymentView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(PaymentView.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to view Payment"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentView.jclass, "jm_view_0", PaymentView.jvm_view_0)



