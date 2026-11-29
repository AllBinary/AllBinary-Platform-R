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

CreditCardType.jclass <- JR.newClass("CreditCardType", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
CreditCardType.jcell_MAXLEN <- 0
CreditCardType.jclinitDone <- FALSE
CreditCardType.jclinit <- function() {
    if (!CreditCardType.jclinitDone) {
        CreditCardType.jclinitDone <<- TRUE
        CreditCardType.jcell_MAXLEN <<- 19
    }
    invisible(NULL)
}
CreditCardType.jstatic_MAXLEN <- function() { CreditCardType.jclinit(); CreditCardType.jcell_MAXLEN }
CreditCardType.jsetstatic_MAXLEN <- function(jvalue) { CreditCardType.jclinit(); CreditCardType.jcell_MAXLEN <<- jvalue; invisible(jvalue) }

CreditCardType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

CreditCardType.jinit_1 <- function(this, cardType) {
    JObject.jinit_0(this)
    CreditCardType.jfields(this)
        this$name <- cardType
    invisible(this)
}
CreditCardType.jnew_1 <- function(jp1) { this <- JR.newObject(CreditCardType.jclass); CreditCardType.jinit_1(this, jp1); this }

CreditCardType.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(CreditCardType.jclass, "jm_toString_0", CreditCardType.jvm_toString_0)



