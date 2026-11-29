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

TenderTypeFactory.jclass <- JR.newClass("TenderTypeFactory", function() JObject.jclass, function() list(),
    list(CREDITCARD = NULL, CHECK = NULL, ACH = NULL), FALSE)
TenderTypeFactory.jcell_instance <- NULL
TenderTypeFactory.jclinitDone <- FALSE
TenderTypeFactory.jclinit <- function() {
    if (!TenderTypeFactory.jclinitDone) {
        TenderTypeFactory.jclinitDone <<- TRUE
        TenderTypeFactory.jcell_instance <<- TenderTypeFactory.jnew_0()
    }
    invisible(NULL)
}
TenderTypeFactory.jstatic_instance <- function() { TenderTypeFactory.jclinit(); TenderTypeFactory.jcell_instance }
TenderTypeFactory.jsetstatic_instance <- function(jvalue) { TenderTypeFactory.jclinit(); TenderTypeFactory.jcell_instance <<- jvalue; invisible(jvalue) }

TenderTypeFactory.jfields <- function(this) {
    this$CREDITCARD <- TenderType.jnew_1("Credit Card")
    this$CHECK <- TenderType.jnew_1("Check")
    this$ACH <- TenderType.jnew_1("Ach")
    invisible(NULL)
}
TenderTypeFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TenderTypeFactory.jfields(this)
    invisible(this)
}
TenderTypeFactory.jnew_0 <- function() { this <- JR.newObject(TenderTypeFactory.jclass); TenderTypeFactory.jinit_0(this); this }

TenderTypeFactory.jm_getInstance_0 <- function() {
        return(TenderTypeFactory.jstatic_instance())
}



