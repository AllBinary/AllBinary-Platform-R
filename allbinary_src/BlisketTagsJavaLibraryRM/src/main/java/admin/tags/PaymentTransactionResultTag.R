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

PaymentTransactionResultTag.jclass <- JR.newClass("PaymentTransactionResultTag", function() TableTag.jclass, function() list(),
    list(), FALSE)
PaymentTransactionResultTag.jclinitDone <- FALSE
PaymentTransactionResultTag.jclinit <- function() {
    if (!PaymentTransactionResultTag.jclinitDone) {
        PaymentTransactionResultTag.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentTransactionResultTag.jfields <- function(this) {
    invisible(NULL)
}

PaymentTransactionResultTag.jinit_0 <- function(this) {
    TableTag.jinit_0(this)
    PaymentTransactionResultTag.jfields(this)
        JR.send(this, "jm_setTagHelperFactory_1", PaymentTransactionResultHelperFactory.jnew_0())
        JR.send(this, "jm_setTagRequestHelperFactory_1", PaymentTransactionResultHelperFactory.jnew_0())
    invisible(this)
}
PaymentTransactionResultTag.jnew_0 <- function() { this <- JR.newObject(PaymentTransactionResultTag.jclass); PaymentTransactionResultTag.jinit_0(this); this }



