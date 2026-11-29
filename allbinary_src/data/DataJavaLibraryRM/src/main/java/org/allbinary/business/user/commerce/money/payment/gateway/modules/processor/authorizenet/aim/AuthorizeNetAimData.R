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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.aim

AuthorizeNetAimData.jclass <- JR.newClass("AuthorizeNetAimData", function() JObject.jclass, function() list(),
    list(), FALSE)
AuthorizeNetAimData.jcell_X_DELIM_DATA <- NULL
AuthorizeNetAimData.jcell_X_DELIM_CHAR <- NULL
AuthorizeNetAimData.jcell_X_ENCAP_CHAR <- NULL
AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR <- NULL
AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE <- NULL
AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM <- NULL
AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE <- NULL
AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB <- NULL
AuthorizeNetAimData.jclinitDone <- FALSE
AuthorizeNetAimData.jclinit <- function() {
    if (!AuthorizeNetAimData.jclinitDone) {
        AuthorizeNetAimData.jclinitDone <<- TRUE
        AuthorizeNetAimData.jcell_X_DELIM_DATA <<- "x_delim_data"
        AuthorizeNetAimData.jcell_X_DELIM_CHAR <<- "x_delim_char"
        AuthorizeNetAimData.jcell_X_ENCAP_CHAR <<- "x_encap_char"
        AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR <<- "x_authentication_indicator"
        AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE <<- "x_cardholder_authentication_value"
        AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM <<- "x_drivers_license_num"
        AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE <<- "x_drivers_license_state"
        AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB <<- "x_drivers_license_dob"
    }
    invisible(NULL)
}
AuthorizeNetAimData.jstatic_X_DELIM_DATA <- function() { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_DELIM_DATA }
AuthorizeNetAimData.jsetstatic_X_DELIM_DATA <- function(jvalue) { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_DELIM_DATA <<- jvalue; invisible(jvalue) }
AuthorizeNetAimData.jstatic_X_DELIM_CHAR <- function() { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_DELIM_CHAR }
AuthorizeNetAimData.jsetstatic_X_DELIM_CHAR <- function(jvalue) { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_DELIM_CHAR <<- jvalue; invisible(jvalue) }
AuthorizeNetAimData.jstatic_X_ENCAP_CHAR <- function() { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_ENCAP_CHAR }
AuthorizeNetAimData.jsetstatic_X_ENCAP_CHAR <- function(jvalue) { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_ENCAP_CHAR <<- jvalue; invisible(jvalue) }
AuthorizeNetAimData.jstatic_X_AUTHENTICATION_INDICATOR <- function() { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR }
AuthorizeNetAimData.jsetstatic_X_AUTHENTICATION_INDICATOR <- function(jvalue) { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_AUTHENTICATION_INDICATOR <<- jvalue; invisible(jvalue) }
AuthorizeNetAimData.jstatic_X_CARDHOLDER_AUTHENTICATION_VALUE <- function() { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE }
AuthorizeNetAimData.jsetstatic_X_CARDHOLDER_AUTHENTICATION_VALUE <- function(jvalue) { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_CARDHOLDER_AUTHENTICATION_VALUE <<- jvalue; invisible(jvalue) }
AuthorizeNetAimData.jstatic_X_DRIVERS_LICENSE_NUM <- function() { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM }
AuthorizeNetAimData.jsetstatic_X_DRIVERS_LICENSE_NUM <- function(jvalue) { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_NUM <<- jvalue; invisible(jvalue) }
AuthorizeNetAimData.jstatic_X_DRIVERS_LICENSE_STATE <- function() { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE }
AuthorizeNetAimData.jsetstatic_X_DRIVERS_LICENSE_STATE <- function(jvalue) { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_STATE <<- jvalue; invisible(jvalue) }
AuthorizeNetAimData.jstatic_X_DRIVERS_LICENSE_DOB <- function() { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB }
AuthorizeNetAimData.jsetstatic_X_DRIVERS_LICENSE_DOB <- function(jvalue) { AuthorizeNetAimData.jclinit(); AuthorizeNetAimData.jcell_X_DRIVERS_LICENSE_DOB <<- jvalue; invisible(jvalue) }

AuthorizeNetAimData.jfields <- function(this) {
    invisible(NULL)
}

AuthorizeNetAimData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AuthorizeNetAimData.jfields(this)
    invisible(this)
}
AuthorizeNetAimData.jnew_0 <- function() { this <- JR.newObject(AuthorizeNetAimData.jclass); AuthorizeNetAimData.jinit_0(this); this }



