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
# package views.admin.payment.gateways

PaymentGatewaysView.jclass <- JR.newClass("PaymentGatewaysView", function() HttpStoreComponentView.jclass, function() list(DomNodeInterface.jclass),
    list(logUtil = NULL, paymentGatewayVector = NULL), FALSE)
PaymentGatewaysView.jclinitDone <- FALSE
PaymentGatewaysView.jclinit <- function() {
    if (!PaymentGatewaysView.jclinitDone) {
        PaymentGatewaysView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentGatewaysView.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
    invisible(NULL)
}

PaymentGatewaysView.jinit_2 <- function(this, transformInfoInterface, gatewayVector) {
        HttpStoreComponentView.jinit_1(this, transformInfoInterface)
        PaymentGatewaysView.jfields(this)
        this$paymentGatewayVector <- gatewayVector
    invisible(this)
}
PaymentGatewaysView.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PaymentGatewaysView.jclass); PaymentGatewaysView.jinit_2(this, jp1, jp2); this }

PaymentGatewaysView.jvm_toXmlNode_1 <- function(this, document) {
        jcaught1 <- tryCatch({
            storeName <- JR.send(JR.send(this, "jm_getTransformInfoInterface_0"), "jm_getStoreName_0")
            paymentGatewaysNode <- JR.send(document, "jm_createElement_1", PaymentGatewaysData.jstatic_NAME())
            size <- JR.send(this$paymentGatewayVector, "jm_size_0")
            {
                index <- 0
                while (index < size) {
                paymentType <- JR.send(this$paymentGatewayVector, "jm_get_1", index)
                hashMap <- JR.send(paymentType, "jm_toHashMap_0")
                JR.send(hashMap, "jm_put_2", JR.get(EntryData.jm_getInstance_0(), "DEFAULT"), JR.send(JR.send(JR.send(PaymentTypeUtil.jm_getInstance_0(), "jm_getDefault_1", storeName), "jm_getBasicPaymentType_0"), "jm_getName_0"))
                paymentGatewayNode <- ModDomHelper.jm_createNodeWithValueNodes_3(document, JR.toString(PaymentGatewayData.jstatic_NAME()), hashMap)
                JR.send(paymentGatewaysNode, "jm_appendChild_1", paymentGatewayNode)
                    index <- JR.i32(index + 1)
                }
            }
            return(paymentGatewaysNode)
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "XSLLOGGINGERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "FAILURE"), this, "toXmlNode", e)
            }
            JR.throw(e)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewaysView.jclass, "jm_toXmlNode_1", PaymentGatewaysView.jvm_toXmlNode_1)

PaymentGatewaysView.jvm_addDomNodeInterfaces_0 <- function(this) {
        JR.send(this, "jm_addDomNodeInterface_1", this)
}
JR.defineMethod(PaymentGatewaysView.jclass, "jm_addDomNodeInterfaces_0", PaymentGatewaysView.jvm_addDomNodeInterfaces_0)

PaymentGatewaysView.jvm_view_0 <- function(this) {
        jcaught1 <- tryCatch({
            JR.send(this, "jm_addDomNodeInterfaces_0")
            return(JR.sendSuper(PaymentGatewaysView.jclass, this, "jm_view_0"))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            error <- "Failed to view payment gateways"
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "TAGHELPERERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(this$commonStrings, "EXCEPTION"), this, "view()", e)
            }
            return(error)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentGatewaysView.jclass, "jm_view_0", PaymentGatewaysView.jvm_view_0)



