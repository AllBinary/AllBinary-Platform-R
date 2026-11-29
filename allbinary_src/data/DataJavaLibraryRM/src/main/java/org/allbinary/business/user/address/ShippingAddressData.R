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
# package org.allbinary.business.user.address

ShippingAddressData.jclass <- JR.newClass("ShippingAddressData", function() JObject.jclass, function() list(),
    list(), FALSE)
ShippingAddressData.jcell_SETTOBILLINGADDRESS <- NULL
ShippingAddressData.jcell_SELECT <- NULL
ShippingAddressData.jcell_SELECTNAME <- NULL
ShippingAddressData.jcell_MULTIPLE <- NULL
ShippingAddressData.jcell_SHIPPINGADDRESSES <- NULL
ShippingAddressData.jcell_SHIPPINGADDRESS <- NULL
ShippingAddressData.jcell_ID <- NULL
ShippingAddressData.jcell_ADDRESS <- NULL
ShippingAddressData.jcell_NAME <- NULL
ShippingAddressData.jcell_STREET <- NULL
ShippingAddressData.jcell_CITY <- NULL
ShippingAddressData.jcell_STATE <- NULL
ShippingAddressData.jcell_CODE <- NULL
ShippingAddressData.jcell_COUNTRY <- NULL
ShippingAddressData.jcell_TAX <- NULL
ShippingAddressData.jclinitDone <- FALSE
ShippingAddressData.jclinit <- function() {
    if (!ShippingAddressData.jclinitDone) {
        ShippingAddressData.jclinitDone <<- TRUE
        ShippingAddressData.jcell_SETTOBILLINGADDRESS <<- "Set To Billing Address"
        ShippingAddressData.jcell_SELECT <<- "Select Shipping Address"
        ShippingAddressData.jcell_SELECTNAME <<- "SELECTSHIPPINGADDRESS"
        ShippingAddressData.jcell_MULTIPLE <<- "SHIPPINGADDRESSES"
        ShippingAddressData.jcell_SHIPPINGADDRESSES <<- "SHIPPINGADDRESSES"
        ShippingAddressData.jcell_SHIPPINGADDRESS <<- "SHIPPINGADDRESS"
        ShippingAddressData.jcell_ID <<- "SHIPPINGADDRESS_ID"
        ShippingAddressData.jcell_ADDRESS <<- "SHIPPINGADDRESS_ADDRESS"
        ShippingAddressData.jcell_NAME <<- "SHIPPINGADDRESS_NAME"
        ShippingAddressData.jcell_STREET <<- "SHIPPINGADDRESS_STREET"
        ShippingAddressData.jcell_CITY <<- "SHIPPINGADDRESS_CITY"
        ShippingAddressData.jcell_STATE <<- "SHIPPINGADDRESS_STATE"
        ShippingAddressData.jcell_CODE <<- "SHIPPINGADDRESS_CODE"
        ShippingAddressData.jcell_COUNTRY <<- "SHIPPINGADDRESS_COUNTRY"
        ShippingAddressData.jcell_TAX <<- "SHIPPINGADDRESS_TAX"
    }
    invisible(NULL)
}
ShippingAddressData.jstatic_SETTOBILLINGADDRESS <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_SETTOBILLINGADDRESS }
ShippingAddressData.jsetstatic_SETTOBILLINGADDRESS <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_SETTOBILLINGADDRESS <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_SELECT <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_SELECT }
ShippingAddressData.jsetstatic_SELECT <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_SELECT <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_SELECTNAME <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_SELECTNAME }
ShippingAddressData.jsetstatic_SELECTNAME <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_SELECTNAME <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_MULTIPLE <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_MULTIPLE }
ShippingAddressData.jsetstatic_MULTIPLE <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_MULTIPLE <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_SHIPPINGADDRESSES <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_SHIPPINGADDRESSES }
ShippingAddressData.jsetstatic_SHIPPINGADDRESSES <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_SHIPPINGADDRESSES <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_SHIPPINGADDRESS <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_SHIPPINGADDRESS }
ShippingAddressData.jsetstatic_SHIPPINGADDRESS <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_SHIPPINGADDRESS <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_ID <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_ID }
ShippingAddressData.jsetstatic_ID <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_ID <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_ADDRESS <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_ADDRESS }
ShippingAddressData.jsetstatic_ADDRESS <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_ADDRESS <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_NAME <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_NAME }
ShippingAddressData.jsetstatic_NAME <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_NAME <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_STREET <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_STREET }
ShippingAddressData.jsetstatic_STREET <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_STREET <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_CITY <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_CITY }
ShippingAddressData.jsetstatic_CITY <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_CITY <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_STATE <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_STATE }
ShippingAddressData.jsetstatic_STATE <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_STATE <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_CODE <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_CODE }
ShippingAddressData.jsetstatic_CODE <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_CODE <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_COUNTRY <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_COUNTRY }
ShippingAddressData.jsetstatic_COUNTRY <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_COUNTRY <<- jvalue; invisible(jvalue) }
ShippingAddressData.jstatic_TAX <- function() { ShippingAddressData.jclinit(); ShippingAddressData.jcell_TAX }
ShippingAddressData.jsetstatic_TAX <- function(jvalue) { ShippingAddressData.jclinit(); ShippingAddressData.jcell_TAX <<- jvalue; invisible(jvalue) }

ShippingAddressData.jfields <- function(this) {
    invisible(NULL)
}

ShippingAddressData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShippingAddressData.jfields(this)
    invisible(this)
}
ShippingAddressData.jnew_0 <- function() { this <- JR.newObject(ShippingAddressData.jclass); ShippingAddressData.jinit_0(this); this }



