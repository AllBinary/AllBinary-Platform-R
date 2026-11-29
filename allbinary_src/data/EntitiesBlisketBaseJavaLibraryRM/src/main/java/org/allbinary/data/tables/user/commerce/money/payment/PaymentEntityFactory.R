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
# package org.allbinary.data.tables.user.commerce.money.payment

PaymentEntityFactory.jclass <- JR.newClass("PaymentEntityFactory", function() JObject.jclass, function() list(),
    list(logUtil = NULL), FALSE)
PaymentEntityFactory.jcell_instance <- NULL
PaymentEntityFactory.jclinitDone <- FALSE
PaymentEntityFactory.jclinit <- function() {
    if (!PaymentEntityFactory.jclinitDone) {
        PaymentEntityFactory.jclinitDone <<- TRUE
        PaymentEntityFactory.jcell_instance <<- PaymentEntityFactory.jnew_0()
    }
    invisible(NULL)
}
PaymentEntityFactory.jstatic_instance <- function() { PaymentEntityFactory.jclinit(); PaymentEntityFactory.jcell_instance }
PaymentEntityFactory.jsetstatic_instance <- function(jvalue) { PaymentEntityFactory.jclinit(); PaymentEntityFactory.jcell_instance <<- jvalue; invisible(jvalue) }

PaymentEntityFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

PaymentEntityFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentEntityFactory.jfields(this)
    invisible(this)
}
PaymentEntityFactory.jnew_0 <- function() { this <- JR.newObject(PaymentEntityFactory.jclass); PaymentEntityFactory.jinit_0(this); this }

PaymentEntityFactory.jm_getInstance_0 <- function() {
        return(PaymentEntityFactory.jstatic_instance())
}

PaymentEntityFactory.jvm_getPaymentEntityInstance_0 <- function(this) {
        jcaught1 <- tryCatch({
            return(PaymentEntity.jnew_0())
            NULL
        }, error = function(jerror) JR.caught(jerror))
        if (!is.null(jcaught1)) {
            if (JR.instanceOf(jcaught1, Exception.jclass)) {
                e <- jcaught1
            commonStrings <- CommonStrings.jm_getInstance_0()
            if (JR.send(LogConfigTypes.jstatic_LOGGING(), "jm_contains_1", JR.get(LogConfigTypeFactory.jm_getInstance_0(), "ENTITYFACTORYERROR"))) {
                JR.send(this$logUtil, "jm_put_4", JR.get(commonStrings, "EXCEPTION"), this, JR.get(commonStrings, "GET_INSTANCE"), e)
            }
            return(NULL)
            } else JR.throw(jcaught1)
        }
}
JR.defineMethod(PaymentEntityFactory.jclass, "jm_getPaymentEntityInstance_0", PaymentEntityFactory.jvm_getPaymentEntityInstance_0)



