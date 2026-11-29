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

StreetAddressData.jclass <- JR.newClass("StreetAddressData", function() JObject.jclass, function() list(),
    list(), FALSE)
StreetAddressData.jcell_MAX <- 0
StreetAddressData.jcell_MIN <- 0
StreetAddressData.jcell_FORM <- NULL
StreetAddressData.jcell_STATES <- NULL
StreetAddressData.jcell_NUMBEROFADDRESSES <- NULL
StreetAddressData.jcell_ID <- NULL
StreetAddressData.jcell_DEFAULT <- NULL
StreetAddressData.jcell_ADDRESS <- NULL
StreetAddressData.jcell_NAME <- NULL
StreetAddressData.jcell_STREET <- NULL
StreetAddressData.jcell_CITY <- NULL
StreetAddressData.jcell_STATE <- NULL
StreetAddressData.jcell_CODE <- NULL
StreetAddressData.jcell_COUNTRY <- NULL
StreetAddressData.jclinitDone <- FALSE
StreetAddressData.jclinit <- function() {
    if (!StreetAddressData.jclinitDone) {
        StreetAddressData.jclinitDone <<- TRUE
        StreetAddressData.jcell_MAX <<- 255
        StreetAddressData.jcell_MIN <<- 0
        StreetAddressData.jcell_FORM <<- "FORM"
        StreetAddressData.jcell_STATES <<- "STATES"
        StreetAddressData.jcell_NUMBEROFADDRESSES <<- "STREETADDRESS_NUMBEROFADDRESSES"
        StreetAddressData.jcell_ID <<- "STREETADDRESS_ID"
        StreetAddressData.jcell_DEFAULT <<- "STREETADDRESS_DEFAULT_ADDRESS"
        StreetAddressData.jcell_ADDRESS <<- "STREETADDRESS_ADDRESS"
        StreetAddressData.jcell_NAME <<- "STREETADDRESS_NAME"
        StreetAddressData.jcell_STREET <<- "STREETADDRESS_STREET"
        StreetAddressData.jcell_CITY <<- "STREETADDRESS_CITY"
        StreetAddressData.jcell_STATE <<- "STREETADDRESS_STATE"
        StreetAddressData.jcell_CODE <<- "STREETADDRESS_CODE"
        StreetAddressData.jcell_COUNTRY <<- "STREETADDRESS_COUNTRY"
    }
    invisible(NULL)
}
StreetAddressData.jstatic_MAX <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_MAX }
StreetAddressData.jsetstatic_MAX <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_MAX <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_MIN <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_MIN }
StreetAddressData.jsetstatic_MIN <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_MIN <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_FORM <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_FORM }
StreetAddressData.jsetstatic_FORM <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_FORM <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_STATES <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_STATES }
StreetAddressData.jsetstatic_STATES <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_STATES <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_NUMBEROFADDRESSES <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_NUMBEROFADDRESSES }
StreetAddressData.jsetstatic_NUMBEROFADDRESSES <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_NUMBEROFADDRESSES <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_ID <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_ID }
StreetAddressData.jsetstatic_ID <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_ID <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_DEFAULT <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_DEFAULT }
StreetAddressData.jsetstatic_DEFAULT <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_DEFAULT <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_ADDRESS <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_ADDRESS }
StreetAddressData.jsetstatic_ADDRESS <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_ADDRESS <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_NAME <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_NAME }
StreetAddressData.jsetstatic_NAME <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_NAME <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_STREET <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_STREET }
StreetAddressData.jsetstatic_STREET <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_STREET <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_CITY <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_CITY }
StreetAddressData.jsetstatic_CITY <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_CITY <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_STATE <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_STATE }
StreetAddressData.jsetstatic_STATE <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_STATE <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_CODE <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_CODE }
StreetAddressData.jsetstatic_CODE <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_CODE <<- jvalue; invisible(jvalue) }
StreetAddressData.jstatic_COUNTRY <- function() { StreetAddressData.jclinit(); StreetAddressData.jcell_COUNTRY }
StreetAddressData.jsetstatic_COUNTRY <- function(jvalue) { StreetAddressData.jclinit(); StreetAddressData.jcell_COUNTRY <<- jvalue; invisible(jvalue) }

StreetAddressData.jfields <- function(this) {
    invisible(NULL)
}

StreetAddressData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StreetAddressData.jfields(this)
    invisible(this)
}
StreetAddressData.jnew_0 <- function() { this <- JR.newObject(StreetAddressData.jclass); StreetAddressData.jinit_0(this); this }



