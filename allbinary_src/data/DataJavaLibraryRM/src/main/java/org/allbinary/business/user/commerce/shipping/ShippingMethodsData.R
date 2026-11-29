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
# package org.allbinary.business.user.commerce.shipping

ShippingMethodsData.jclass <- JR.newClass("ShippingMethodsData", function() JObject.jclass, function() list(),
    list(), FALSE)
ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES <- NULL
ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY <- NULL
ShippingMethodsData.jcell_SHIPPINGMETHODS <- NULL
ShippingMethodsData.jcell_NAME <- NULL
ShippingMethodsData.jcell_SHIPPINGCOST <- NULL
ShippingMethodsData.jcell_TAXRATE <- NULL
ShippingMethodsData.jcell_SUBTOTAL <- NULL
ShippingMethodsData.jcell_TAX <- NULL
ShippingMethodsData.jcell_TOTAL <- NULL
ShippingMethodsData.jclinitDone <- FALSE
ShippingMethodsData.jclinit <- function() {
    if (!ShippingMethodsData.jclinitDone) {
        ShippingMethodsData.jclinitDone <<- TRUE
        ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES <<- "SHIPPINGMETHODS_ORDERSUMMARIES"
        ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY <<- "SHIPPINGMETHOD_ORDERSUMMARY"
        ShippingMethodsData.jcell_SHIPPINGMETHODS <<- "SHIPPINGMETHODS"
        ShippingMethodsData.jcell_NAME <<- "SHIPPINGMETHODS_NAME"
        ShippingMethodsData.jcell_SHIPPINGCOST <<- "SHIPPINGMETHOD_SHIPPINGCOST"
        ShippingMethodsData.jcell_TAXRATE <<- "SHIPPINGMETHOD_TAXRATE"
        ShippingMethodsData.jcell_SUBTOTAL <<- "SHIPPINGMETHOD_SUBTOTAL"
        ShippingMethodsData.jcell_TAX <<- "SHIPPINGMETHOD_TAX"
        ShippingMethodsData.jcell_TOTAL <<- "SHIPPINGMETHOD_TOTAL"
    }
    invisible(NULL)
}
ShippingMethodsData.jstatic_SHIPPINGMETHODSORDERSUMMARIES <- function() { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES }
ShippingMethodsData.jsetstatic_SHIPPINGMETHODSORDERSUMMARIES <- function(jvalue) { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_SHIPPINGMETHODSORDERSUMMARIES <<- jvalue; invisible(jvalue) }
ShippingMethodsData.jstatic_SHIPPINGMETHODORDERSUMMARY <- function() { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY }
ShippingMethodsData.jsetstatic_SHIPPINGMETHODORDERSUMMARY <- function(jvalue) { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_SHIPPINGMETHODORDERSUMMARY <<- jvalue; invisible(jvalue) }
ShippingMethodsData.jstatic_SHIPPINGMETHODS <- function() { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_SHIPPINGMETHODS }
ShippingMethodsData.jsetstatic_SHIPPINGMETHODS <- function(jvalue) { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_SHIPPINGMETHODS <<- jvalue; invisible(jvalue) }
ShippingMethodsData.jstatic_NAME <- function() { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_NAME }
ShippingMethodsData.jsetstatic_NAME <- function(jvalue) { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_NAME <<- jvalue; invisible(jvalue) }
ShippingMethodsData.jstatic_SHIPPINGCOST <- function() { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_SHIPPINGCOST }
ShippingMethodsData.jsetstatic_SHIPPINGCOST <- function(jvalue) { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_SHIPPINGCOST <<- jvalue; invisible(jvalue) }
ShippingMethodsData.jstatic_TAXRATE <- function() { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_TAXRATE }
ShippingMethodsData.jsetstatic_TAXRATE <- function(jvalue) { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_TAXRATE <<- jvalue; invisible(jvalue) }
ShippingMethodsData.jstatic_SUBTOTAL <- function() { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_SUBTOTAL }
ShippingMethodsData.jsetstatic_SUBTOTAL <- function(jvalue) { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_SUBTOTAL <<- jvalue; invisible(jvalue) }
ShippingMethodsData.jstatic_TAX <- function() { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_TAX }
ShippingMethodsData.jsetstatic_TAX <- function(jvalue) { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_TAX <<- jvalue; invisible(jvalue) }
ShippingMethodsData.jstatic_TOTAL <- function() { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_TOTAL }
ShippingMethodsData.jsetstatic_TOTAL <- function(jvalue) { ShippingMethodsData.jclinit(); ShippingMethodsData.jcell_TOTAL <<- jvalue; invisible(jvalue) }

ShippingMethodsData.jfields <- function(this) {
    invisible(NULL)
}
ShippingMethodsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShippingMethodsData.jfields(this)
    invisible(this)
}
ShippingMethodsData.jnew_0 <- function() { this <- JR.newObject(ShippingMethodsData.jclass); ShippingMethodsData.jinit_0(this); this }



