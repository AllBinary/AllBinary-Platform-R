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
# package org.allbinary.business.user.commerce.money.tax.components

TaxData.jclass <- JR.newClass("TaxData", function() JObject.jclass, function() list(),
    list(), FALSE)
TaxData.jcell_NAME <- NULL
TaxData.jcell_RATE <- NULL
TaxData.jclinitDone <- FALSE
TaxData.jclinit <- function() {
    if (!TaxData.jclinitDone) {
        TaxData.jclinitDone <<- TRUE
        TaxData.jcell_NAME <<- "TAX_NAME"
        TaxData.jcell_RATE <<- "TAX_RATE"
    }
    invisible(NULL)
}
TaxData.jstatic_NAME <- function() { TaxData.jclinit(); TaxData.jcell_NAME }
TaxData.jsetstatic_NAME <- function(jvalue) { TaxData.jclinit(); TaxData.jcell_NAME <<- jvalue; invisible(jvalue) }
TaxData.jstatic_RATE <- function() { TaxData.jclinit(); TaxData.jcell_RATE }
TaxData.jsetstatic_RATE <- function(jvalue) { TaxData.jclinit(); TaxData.jcell_RATE <<- jvalue; invisible(jvalue) }

TaxData.jfields <- function(this) {
    invisible(NULL)
}

TaxData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    TaxData.jfields(this)
    invisible(this)
}
TaxData.jnew_0 <- function() { this <- JR.newObject(TaxData.jclass); TaxData.jinit_0(this); this }



