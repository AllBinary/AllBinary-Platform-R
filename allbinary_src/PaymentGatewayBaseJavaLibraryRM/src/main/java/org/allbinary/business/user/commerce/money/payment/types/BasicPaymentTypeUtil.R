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
# package org.allbinary.business.user.commerce.money.payment.types

BasicPaymentTypeUtil.jclass <- JR.newClass("BasicPaymentTypeUtil", function() JObject.jclass, function() list(),
    list(paymentTypeVector = NULL), FALSE)
BasicPaymentTypeUtil.jcell_instance <- NULL
BasicPaymentTypeUtil.jclinitDone <- FALSE
BasicPaymentTypeUtil.jclinit <- function() {
    if (!BasicPaymentTypeUtil.jclinitDone) {
        BasicPaymentTypeUtil.jclinitDone <<- TRUE
        BasicPaymentTypeUtil.jcell_instance <<- BasicPaymentTypeUtil.jnew_0()
        (function() {
        invisible(NULL)
        })()
    }
    invisible(NULL)
}
BasicPaymentTypeUtil.jstatic_instance <- function() { BasicPaymentTypeUtil.jclinit(); BasicPaymentTypeUtil.jcell_instance }
BasicPaymentTypeUtil.jsetstatic_instance <- function(jvalue) { BasicPaymentTypeUtil.jclinit(); BasicPaymentTypeUtil.jcell_instance <<- jvalue; invisible(jvalue) }

BasicPaymentTypeUtil.jfields <- function(this) {
    this$paymentTypeVector <- BasicArrayListD.jnew_0()
    invisible(NULL)
}

BasicPaymentTypeUtil.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicPaymentTypeUtil.jfields(this)
    invisible(this)
}
BasicPaymentTypeUtil.jnew_0 <- function() { this <- JR.newObject(BasicPaymentTypeUtil.jclass); BasicPaymentTypeUtil.jinit_0(this); this }

BasicPaymentTypeUtil.jm_getInstance_0 <- function() {
        return(BasicPaymentTypeUtil.jstatic_instance())
}

BasicPaymentTypeUtil.jvm_add_1 <- function(this, paymentType) {
        JR.send(this$paymentTypeVector, "jm_add_1", paymentType)
}
JR.defineMethod(BasicPaymentTypeUtil.jclass, "jm_add_1", BasicPaymentTypeUtil.jvm_add_1)

BasicPaymentTypeUtil.jvm_get_1 <- function(this, paymentTypeString) {
        size <- JR.send(this$paymentTypeVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            paymentType <- JR.send(this$paymentTypeVector, "jm_get_1", i)
            if (JR.send(JR.send(paymentType, "jm_getName_0"), "jm_compareTo_1", paymentTypeString) == 0) {
                return(paymentType)
            }
                i <- JR.i32(i + 1)
            }
        }
        JR.throw(Exception.jnew_1(JR.concat("Unknown PaymentType: ", JR.str(paymentTypeString))))
}
JR.defineMethod(BasicPaymentTypeUtil.jclass, "jm_get_1", BasicPaymentTypeUtil.jvm_get_1)

BasicPaymentTypeUtil.jvm_isContain_1 <- function(this, paymentType) {
        return(JR.send(this$paymentTypeVector, "jm_contains_1", paymentType))
}
JR.defineMethod(BasicPaymentTypeUtil.jclass, "jm_isContain_1", BasicPaymentTypeUtil.jvm_isContain_1)

BasicPaymentTypeUtil.jvm_difference_1 <- function(this, a_PaymentTypeVector) {
        diff <- BasicArrayListD.jnew_0()
        size <- JR.send(this$paymentTypeVector, "jm_size_0")
        {
            i <- 0
            while (i < size) {
            paymentType <- JR.send(this$paymentTypeVector, "jm_get_1", i)
            if (!JR.send(a_PaymentTypeVector, "jm_contains_1", paymentType)) {
                JR.send(diff, "jm_add_1", paymentType)
            }
                i <- JR.i32(i + 1)
            }
        }
        return(diff)
}
JR.defineMethod(BasicPaymentTypeUtil.jclass, "jm_difference_1", BasicPaymentTypeUtil.jvm_difference_1)



