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

TransactionTypeFactory.jclass <- JR.newClass("TransactionTypeFactory", function() JObject.jclass, function() list(),
    list(SALE = NULL, CREDIT = NULL, AUTHORIZATION = NULL, DELAYEDCAPTURE = NULL, VOID = NULL, INQUIRY = NULL), FALSE)
TransactionTypeFactory.jcell_instance <- NULL
TransactionTypeFactory.jclinitDone <- FALSE
TransactionTypeFactory.jclinit <- function() {
    if (!TransactionTypeFactory.jclinitDone) {
        TransactionTypeFactory.jclinitDone <<- TRUE
        TransactionTypeFactory.jcell_instance <<- TransactionTypeFactory.jnew_0()
    }
    invisible(NULL)
}
TransactionTypeFactory.jstatic_instance <- function() { TransactionTypeFactory.jclinit(); TransactionTypeFactory.jcell_instance }
TransactionTypeFactory.jsetstatic_instance <- function(jvalue) { TransactionTypeFactory.jclinit(); TransactionTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TransactionTypeFactory.jfields <- function(this) {
    this$SALE <- TransactionType.jnew_1("Sale")
    this$CREDIT <- TransactionType.jnew_1("Credit")
    this$AUTHORIZATION <- TransactionType.jnew_1("Authorization")
    this$DELAYEDCAPTURE <- TransactionType.jnew_1("Delayed Capture")
    this$VOID <- TransactionType.jnew_1("Void")
    this$INQUIRY <- TransactionType.jnew_1("Inquiry")
    invisible(NULL)
}
TransactionTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TransactionTypeFactory.jfields(this)
    invisible(this)
}
TransactionTypeFactory.jnew_0 <- function() { this <- JR.newObject(TransactionTypeFactory.jclass); TransactionTypeFactory.jinit_0(this); this }

TransactionTypeFactory.jm_getInstance_0 <- function() {
        return(TransactionTypeFactory.jstatic_instance())
}



