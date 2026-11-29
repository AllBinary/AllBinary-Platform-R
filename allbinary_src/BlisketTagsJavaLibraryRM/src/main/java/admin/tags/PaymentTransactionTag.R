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
# package admin.tags

PaymentTransactionTag.jclass <- JR.newClass("PaymentTransactionTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
PaymentTransactionTag.jclinitDone <- FALSE
PaymentTransactionTag.jclinit <- function() {
    if (!PaymentTransactionTag.jclinitDone) {
        PaymentTransactionTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentTransactionTag.jfields <- function(this) {
    invisible(NULL)
}

PaymentTransactionTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    PaymentTransactionTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", PaymentTransactionHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", PaymentTransactionHelperFactory.jnew_0())
    invisible(this)
}
PaymentTransactionTag.jnew_0 <- function() { this <- JR.newObject(PaymentTransactionTag.jclass); PaymentTransactionTag.jinit_0(this); this }



