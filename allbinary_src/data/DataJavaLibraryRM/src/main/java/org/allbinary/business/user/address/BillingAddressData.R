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

BillingAddressData.jclass <- JR.newClass("BillingAddressData", function() JObject.jclass, function() list(),
    list(), FALSE)
BillingAddressData.jcell_MAX <- 0
BillingAddressData.jcell_MIN <- 0
BillingAddressData.jcell_MULTIPLE <- NULL
BillingAddressData.jcell_STATES <- NULL
BillingAddressData.jcell_SETTOSHIPPINGADDRESS <- NULL
BillingAddressData.jcell_SELECT <- NULL
BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME <- NULL
BillingAddressData.jcell_BILLINGADDRESSES <- NULL
BillingAddressData.jcell_BILLINGADDRESS <- NULL
BillingAddressData.jcell_ID <- NULL
BillingAddressData.jcell_ADDRESS <- NULL
BillingAddressData.jcell_NAME <- NULL
BillingAddressData.jcell_STREET <- NULL
BillingAddressData.jcell_CITY <- NULL
BillingAddressData.jcell_STATE <- NULL
BillingAddressData.jcell_CODE <- NULL
BillingAddressData.jcell_COUNTRY <- NULL
BillingAddressData.jclinitDone <- FALSE
BillingAddressData.jclinit <- function() {
    if (!BillingAddressData.jclinitDone) {
        BillingAddressData.jclinitDone <<- TRUE
        BillingAddressData.jcell_MAX <<- 255
        BillingAddressData.jcell_MIN <<- 0
        BillingAddressData.jcell_MULTIPLE <<- "BILLINGADDRESSES"
        BillingAddressData.jcell_STATES <<- "BILLINGADDRESS_STATES"
        BillingAddressData.jcell_SETTOSHIPPINGADDRESS <<- "Set To Shipping Address"
        BillingAddressData.jcell_SELECT <<- "Select Billing Address"
        BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME <<- "SETTOSHIPPINGADDRESS"
        BillingAddressData.jcell_BILLINGADDRESSES <<- "BILLINGADDRESSES"
        BillingAddressData.jcell_BILLINGADDRESS <<- "BILLINGADDRESS"
        BillingAddressData.jcell_ID <<- "BILLINGADDRESS_ID"
        BillingAddressData.jcell_ADDRESS <<- "BILLINGADDRESS_ADDRESS"
        BillingAddressData.jcell_NAME <<- "BILLINGADDRESS_NAME"
        BillingAddressData.jcell_STREET <<- "BILLINGADDRESS_STREET"
        BillingAddressData.jcell_CITY <<- "BILLINGADDRESS_CITY"
        BillingAddressData.jcell_STATE <<- "BILLINGADDRESS_STATE"
        BillingAddressData.jcell_CODE <<- "BILLINGADDRESS_CODE"
        BillingAddressData.jcell_COUNTRY <<- "BILLINGADDRESS_COUNTRY"
    }
    invisible(NULL)
}
BillingAddressData.jstatic_MAX <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_MAX }
BillingAddressData.jsetstatic_MAX <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_MAX <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_MIN <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_MIN }
BillingAddressData.jsetstatic_MIN <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_MIN <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_MULTIPLE <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_MULTIPLE }
BillingAddressData.jsetstatic_MULTIPLE <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_MULTIPLE <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_STATES <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_STATES }
BillingAddressData.jsetstatic_STATES <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_STATES <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_SETTOSHIPPINGADDRESS <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_SETTOSHIPPINGADDRESS }
BillingAddressData.jsetstatic_SETTOSHIPPINGADDRESS <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_SETTOSHIPPINGADDRESS <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_SELECT <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_SELECT }
BillingAddressData.jsetstatic_SELECT <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_SELECT <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_SETTOSHIPPINGADDRESSNAME <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME }
BillingAddressData.jsetstatic_SETTOSHIPPINGADDRESSNAME <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_SETTOSHIPPINGADDRESSNAME <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_BILLINGADDRESSES <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_BILLINGADDRESSES }
BillingAddressData.jsetstatic_BILLINGADDRESSES <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_BILLINGADDRESSES <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_BILLINGADDRESS <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_BILLINGADDRESS }
BillingAddressData.jsetstatic_BILLINGADDRESS <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_BILLINGADDRESS <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_ID <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_ID }
BillingAddressData.jsetstatic_ID <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_ID <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_ADDRESS <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_ADDRESS }
BillingAddressData.jsetstatic_ADDRESS <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_ADDRESS <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_NAME <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_NAME }
BillingAddressData.jsetstatic_NAME <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_NAME <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_STREET <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_STREET }
BillingAddressData.jsetstatic_STREET <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_STREET <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_CITY <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_CITY }
BillingAddressData.jsetstatic_CITY <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_CITY <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_STATE <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_STATE }
BillingAddressData.jsetstatic_STATE <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_STATE <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_CODE <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_CODE }
BillingAddressData.jsetstatic_CODE <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_CODE <<- jvalue; invisible(jvalue) }
BillingAddressData.jstatic_COUNTRY <- function() { BillingAddressData.jclinit(); BillingAddressData.jcell_COUNTRY }
BillingAddressData.jsetstatic_COUNTRY <- function(jvalue) { BillingAddressData.jclinit(); BillingAddressData.jcell_COUNTRY <<- jvalue; invisible(jvalue) }

BillingAddressData.jfields <- function(this) {
    invisible(NULL)
}

BillingAddressData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BillingAddressData.jfields(this)
    invisible(this)
}
BillingAddressData.jnew_0 <- function() { this <- JR.newObject(BillingAddressData.jclass); BillingAddressData.jinit_0(this); this }



