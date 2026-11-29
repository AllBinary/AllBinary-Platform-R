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

PaymentGatewaysData.jclass <- JR.newClass("PaymentGatewaysData", function() JObject.jclass, function() list(),
    list(), FALSE)
PaymentGatewaysData.jcell_NAME <- NULL
PaymentGatewaysData.jclinitDone <- FALSE
PaymentGatewaysData.jclinit <- function() {
    if (!PaymentGatewaysData.jclinitDone) {
        PaymentGatewaysData.jclinitDone <<- TRUE
        PaymentGatewaysData.jcell_NAME <<- "PAYMENTGATEWAYS_NAME"
    }
    invisible(NULL)
}
PaymentGatewaysData.jstatic_NAME <- function() { PaymentGatewaysData.jclinit(); PaymentGatewaysData.jcell_NAME }
PaymentGatewaysData.jsetstatic_NAME <- function(jvalue) { PaymentGatewaysData.jclinit(); PaymentGatewaysData.jcell_NAME <<- jvalue; invisible(jvalue) }

PaymentGatewaysData.jfields <- function(this) {
    invisible(NULL)
}

PaymentGatewaysData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentGatewaysData.jfields(this)
    invisible(this)
}
PaymentGatewaysData.jnew_0 <- function() { this <- JR.newObject(PaymentGatewaysData.jclass); PaymentGatewaysData.jinit_0(this); this }



