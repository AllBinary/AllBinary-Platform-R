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

PaymentException.jclass <- JR.newClass("PaymentException", function() Exception.jclass, function() list(),
    list(), FALSE)
PaymentException.jclinitDone <- FALSE
PaymentException.jclinit <- function() {
    if (!PaymentException.jclinitDone) {
        PaymentException.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentException.jfields <- function(this) {
    invisible(NULL)
}

PaymentException.jinit_1 <- function(this, error) {
        Exception.jinit_1(this, error)
        PaymentException.jfields(this)
    invisible(this)
}
PaymentException.jnew_1 <- function(jp1) { this <- JR.newObject(PaymentException.jclass); PaymentException.jinit_1(this, jp1); this }



