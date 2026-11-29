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

CreditCardTypeFactory.jclass <- JR.newClass("CreditCardTypeFactory", function() JObject.jclass, function() list(),
    list(VISA = NULL, MASTERCARD = NULL, DISCOVER = NULL, AMERICANEXPRESS = NULL), FALSE)
CreditCardTypeFactory.jcell_instance <- NULL
CreditCardTypeFactory.jclinitDone <- FALSE
CreditCardTypeFactory.jclinit <- function() {
    if (!CreditCardTypeFactory.jclinitDone) {
        CreditCardTypeFactory.jclinitDone <<- TRUE
        CreditCardTypeFactory.jcell_instance <<- CreditCardTypeFactory.jnew_0()
    }
    invisible(NULL)
}
CreditCardTypeFactory.jstatic_instance <- function() { CreditCardTypeFactory.jclinit(); CreditCardTypeFactory.jcell_instance }
CreditCardTypeFactory.jsetstatic_instance <- function(jvalue) { CreditCardTypeFactory.jclinit(); CreditCardTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

CreditCardTypeFactory.jfields <- function(this) {
    this$VISA <- CreditCardType.jnew_1("Visa")
    this$MASTERCARD <- CreditCardType.jnew_1("MasterCard")
    this$DISCOVER <- CreditCardType.jnew_1("Discover")
    this$AMERICANEXPRESS <- CreditCardType.jnew_1("AMX")
    invisible(NULL)
}
CreditCardTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CreditCardTypeFactory.jfields(this)
    invisible(this)
}
CreditCardTypeFactory.jnew_0 <- function() { this <- JR.newObject(CreditCardTypeFactory.jclass); CreditCardTypeFactory.jinit_0(this); this }

CreditCardTypeFactory.jm_getInstance_0 <- function() {
        return(CreditCardTypeFactory.jstatic_instance())
}



