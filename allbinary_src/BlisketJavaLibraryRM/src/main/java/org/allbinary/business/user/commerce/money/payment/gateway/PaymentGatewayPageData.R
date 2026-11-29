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

PaymentGatewayPageData.jclass <- JR.newClass("PaymentGatewayPageData", function() JObject.jclass, function() list(),
    list(MAKEPAYMENT = NULL, CHECKOUT = NULL, SHIPPING = NULL, SHIPPINGADDRESS = NULL, SHIPPINGADDRESSACTION = NULL, BILLINGADDRESS = NULL, PAYMENT = NULL, AUTHORIZE = NULL, FINISH = NULL), FALSE)
PaymentGatewayPageData.jcell_EXTENSION <- NULL
PaymentGatewayPageData.jcell_NAME <- NULL
PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT <- NULL
PaymentGatewayPageData.jcell_PAYMENTOPTIONS <- NULL
PaymentGatewayPageData.jcell_STARTCHECKOUT <- NULL
PaymentGatewayPageData.jclinitDone <- FALSE
PaymentGatewayPageData.jclinit <- function() {
    if (!PaymentGatewayPageData.jclinitDone) {
        PaymentGatewayPageData.jclinitDone <<- TRUE
        PaymentGatewayPageData.jcell_EXTENSION <<- ".jsp"
        PaymentGatewayPageData.jcell_NAME <<- JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING")
        PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT <<- "MakePayment.jsp"
        PaymentGatewayPageData.jcell_PAYMENTOPTIONS <<- JR.concat("PaymentOptions", JR.str(PaymentGatewayPageData.jstatic_EXTENSION()))
        PaymentGatewayPageData.jcell_STARTCHECKOUT <<- JR.concat("StartCheckout", JR.str(PaymentGatewayPageData.jstatic_EXTENSION()))
    }
    invisible(NULL)
}
PaymentGatewayPageData.jstatic_EXTENSION <- function() { PaymentGatewayPageData.jclinit(); PaymentGatewayPageData.jcell_EXTENSION }
PaymentGatewayPageData.jsetstatic_EXTENSION <- function(jvalue) { PaymentGatewayPageData.jclinit(); PaymentGatewayPageData.jcell_EXTENSION <<- jvalue; invisible(jvalue) }
PaymentGatewayPageData.jstatic_NAME <- function() { PaymentGatewayPageData.jclinit(); PaymentGatewayPageData.jcell_NAME }
PaymentGatewayPageData.jsetstatic_NAME <- function(jvalue) { PaymentGatewayPageData.jclinit(); PaymentGatewayPageData.jcell_NAME <<- jvalue; invisible(jvalue) }
PaymentGatewayPageData.jstatic_FORWARDMAKEPAYMENT <- function() { PaymentGatewayPageData.jclinit(); PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT }
PaymentGatewayPageData.jsetstatic_FORWARDMAKEPAYMENT <- function(jvalue) { PaymentGatewayPageData.jclinit(); PaymentGatewayPageData.jcell_FORWARDMAKEPAYMENT <<- jvalue; invisible(jvalue) }
PaymentGatewayPageData.jstatic_PAYMENTOPTIONS <- function() { PaymentGatewayPageData.jclinit(); PaymentGatewayPageData.jcell_PAYMENTOPTIONS }
PaymentGatewayPageData.jsetstatic_PAYMENTOPTIONS <- function(jvalue) { PaymentGatewayPageData.jclinit(); PaymentGatewayPageData.jcell_PAYMENTOPTIONS <<- jvalue; invisible(jvalue) }
PaymentGatewayPageData.jstatic_STARTCHECKOUT <- function() { PaymentGatewayPageData.jclinit(); PaymentGatewayPageData.jcell_STARTCHECKOUT }
PaymentGatewayPageData.jsetstatic_STARTCHECKOUT <- function(jvalue) { PaymentGatewayPageData.jclinit(); PaymentGatewayPageData.jcell_STARTCHECKOUT <<- jvalue; invisible(jvalue) }

PaymentGatewayPageData.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

PaymentGatewayPageData.jinit_2 <- function(this, location, paymentMethod) {
    JObject.jinit_0(this)
    PaymentGatewayPageData.jfields(this)
        paymentMethodString <- JR.concat(JR.str(PaymentGatewayPageData.jstatic_NAME()), JR.str(paymentMethod))
        stringBuffer <- StringMaker.jnew_0()
        JR.send(stringBuffer, "jm_append_1", location)
        JR.send(stringBuffer, "jm_append_1", "MakePayment")
        JR.send(stringBuffer, "jm_append_1", PaymentGatewayPageData.jstatic_EXTENSION())
        this$MAKEPAYMENT <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", paymentMethodString)
        JR.send(stringBuffer, "jm_append_1", "Checkout")
        JR.send(stringBuffer, "jm_append_1", PaymentGatewayPageData.jstatic_EXTENSION())
        this$CHECKOUT <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", paymentMethodString)
        JR.send(stringBuffer, "jm_append_1", "Shipping")
        JR.send(stringBuffer, "jm_append_1", PaymentGatewayPageData.jstatic_EXTENSION())
        this$SHIPPING <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", paymentMethodString)
        JR.send(stringBuffer, "jm_append_1", "ShippingAddress")
        JR.send(stringBuffer, "jm_append_1", PaymentGatewayPageData.jstatic_EXTENSION())
        this$SHIPPINGADDRESS <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", paymentMethodString)
        JR.send(stringBuffer, "jm_append_1", "ShippingAddressAction")
        JR.send(stringBuffer, "jm_append_1", PaymentGatewayPageData.jstatic_EXTENSION())
        this$SHIPPINGADDRESSACTION <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", paymentMethodString)
        JR.send(stringBuffer, "jm_append_1", "BillingAddress")
        JR.send(stringBuffer, "jm_append_1", PaymentGatewayPageData.jstatic_EXTENSION())
        this$BILLINGADDRESS <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", paymentMethodString)
        JR.send(stringBuffer, "jm_append_1", "Payment")
        JR.send(stringBuffer, "jm_append_1", PaymentGatewayPageData.jstatic_EXTENSION())
        this$PAYMENT <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", paymentMethodString)
        JR.send(stringBuffer, "jm_append_1", "Authorize")
        JR.send(stringBuffer, "jm_append_1", PaymentGatewayPageData.jstatic_EXTENSION())
        this$AUTHORIZE <- JR.toString(stringBuffer)
        JR.send(stringBuffer, "jm_delete_2", 0, JR.send(stringBuffer, "jm_length_0"))
        JR.send(stringBuffer, "jm_append_1", paymentMethodString)
        JR.send(stringBuffer, "jm_append_1", "PaymentFinish")
        JR.send(stringBuffer, "jm_append_1", PaymentGatewayPageData.jstatic_EXTENSION())
        this$FINISH <- JR.toString(stringBuffer)
    invisible(this)
}
PaymentGatewayPageData.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(PaymentGatewayPageData.jclass); PaymentGatewayPageData.jinit_2(this, jp1, jp2); this }



