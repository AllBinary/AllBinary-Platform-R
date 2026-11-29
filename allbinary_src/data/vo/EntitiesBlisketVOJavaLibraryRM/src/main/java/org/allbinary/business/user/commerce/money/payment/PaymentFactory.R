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
# package org.allbinary.business.user.commerce.money.payment

PaymentFactory.jclass <- JR.newClass("PaymentFactory", function() JObject.jclass, function() list(),
    list(), FALSE)
PaymentFactory.jclinitDone <- FALSE
PaymentFactory.jclinit <- function() {
    if (!PaymentFactory.jclinitDone) {
        PaymentFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentFactory.jfields <- function(this) {
    invisible(NULL)
}

PaymentFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentFactory.jfields(this)
    invisible(this)
}
PaymentFactory.jnew_0 <- function() { this <- JR.newObject(PaymentFactory.jclass); PaymentFactory.jinit_0(this); this }

PaymentFactory.jm_getInstance_1 <- function(request) {
        logUtil <- LogUtil.jm_getInstance_0()
        jcaught1 <- tryCatch({
            return(Payment.jnew_1(request))
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "FACTORYERROR"))) {
                JR.send(logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), "PaymentFactory", JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}



