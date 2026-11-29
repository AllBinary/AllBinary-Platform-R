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
# package org.allbinary.business.user.commerce.money.payment.gateway.modules.processor.authorizenet.sim

AuthorizeNetSimData.jclass <- JR.newClass("AuthorizeNetSimData", function() JObject.jclass, function() list(),
    list(), FALSE)
AuthorizeNetSimData.jcell_X_FP_HASH <- NULL
AuthorizeNetSimData.jcell_X_FP_SEQUENCE <- NULL
AuthorizeNetSimData.jcell_X_FP_TIMESTAMP <- NULL
AuthorizeNetSimData.jcell_X_SHOW_FORM <- NULL
AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM <- NULL
AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM <- NULL
AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT <- NULL
AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT <- NULL
AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT <- NULL
AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL <- NULL
AuthorizeNetSimData.jcell_X_LOGO_URL <- NULL
AuthorizeNetSimData.jcell_X_BACKGROUND_URL <- NULL
AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND <- NULL
AuthorizeNetSimData.jcell_X_COLOR_LINK <- NULL
AuthorizeNetSimData.jcell_X_COLOR_TEXT <- NULL
AuthorizeNetSimData.jcell_X_RELAY_URL <- NULL
AuthorizeNetSimData.jclinitDone <- FALSE
AuthorizeNetSimData.jclinit <- function() {
    if (!AuthorizeNetSimData.jclinitDone) {
        AuthorizeNetSimData.jclinitDone <<- TRUE
        AuthorizeNetSimData.jcell_X_FP_HASH <<- "x_fp_hash"
        AuthorizeNetSimData.jcell_X_FP_SEQUENCE <<- "x_fp_sequence"
        AuthorizeNetSimData.jcell_X_FP_TIMESTAMP <<- "x_fp_timestamp"
        AuthorizeNetSimData.jcell_X_SHOW_FORM <<- "x_show_form"
        AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM <<- "x_header_html_payment_form"
        AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM <<- "x_footer_html_payment_form"
        AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT <<- "x_header_html_receipt"
        AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT <<- "x_footer_html_receipt"
        AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT <<- "x_receipt_link_text"
        AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL <<- "x_receipt_link_url"
        AuthorizeNetSimData.jcell_X_LOGO_URL <<- "x_logo_url"
        AuthorizeNetSimData.jcell_X_BACKGROUND_URL <<- "x_background_url"
        AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND <<- "x_color_background"
        AuthorizeNetSimData.jcell_X_COLOR_LINK <<- "x_color_link"
        AuthorizeNetSimData.jcell_X_COLOR_TEXT <<- "x_color_text"
        AuthorizeNetSimData.jcell_X_RELAY_URL <<- "x_relay_url"
    }
    invisible(NULL)
}
AuthorizeNetSimData.jstatic_X_FP_HASH <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_FP_HASH }
AuthorizeNetSimData.jsetstatic_X_FP_HASH <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_FP_HASH <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_FP_SEQUENCE <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_FP_SEQUENCE }
AuthorizeNetSimData.jsetstatic_X_FP_SEQUENCE <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_FP_SEQUENCE <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_FP_TIMESTAMP <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_FP_TIMESTAMP }
AuthorizeNetSimData.jsetstatic_X_FP_TIMESTAMP <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_FP_TIMESTAMP <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_SHOW_FORM <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_SHOW_FORM }
AuthorizeNetSimData.jsetstatic_X_SHOW_FORM <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_SHOW_FORM <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_HEADER_HTML_PAYMENT_FORM <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM }
AuthorizeNetSimData.jsetstatic_X_HEADER_HTML_PAYMENT_FORM <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_HEADER_HTML_PAYMENT_FORM <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_FOOTER_HTML_PAYMENT_FORM <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM }
AuthorizeNetSimData.jsetstatic_X_FOOTER_HTML_PAYMENT_FORM <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_FOOTER_HTML_PAYMENT_FORM <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_HEADER_HTML_RECEIPT <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT }
AuthorizeNetSimData.jsetstatic_X_HEADER_HTML_RECEIPT <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_HEADER_HTML_RECEIPT <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_FOOTER_HTML_RECEIPT <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT }
AuthorizeNetSimData.jsetstatic_X_FOOTER_HTML_RECEIPT <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_FOOTER_HTML_RECEIPT <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_RECEIPT_LINK_TEXT <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT }
AuthorizeNetSimData.jsetstatic_X_RECEIPT_LINK_TEXT <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_RECEIPT_LINK_TEXT <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_RECEIPT_LINK_URL <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL }
AuthorizeNetSimData.jsetstatic_X_RECEIPT_LINK_URL <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_RECEIPT_LINK_URL <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_LOGO_URL <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_LOGO_URL }
AuthorizeNetSimData.jsetstatic_X_LOGO_URL <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_LOGO_URL <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_BACKGROUND_URL <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_BACKGROUND_URL }
AuthorizeNetSimData.jsetstatic_X_BACKGROUND_URL <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_BACKGROUND_URL <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_COLOR_BACKGROUND <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND }
AuthorizeNetSimData.jsetstatic_X_COLOR_BACKGROUND <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_COLOR_BACKGROUND <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_COLOR_LINK <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_COLOR_LINK }
AuthorizeNetSimData.jsetstatic_X_COLOR_LINK <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_COLOR_LINK <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_COLOR_TEXT <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_COLOR_TEXT }
AuthorizeNetSimData.jsetstatic_X_COLOR_TEXT <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_COLOR_TEXT <<- jvalue; invisible(jvalue) }
AuthorizeNetSimData.jstatic_X_RELAY_URL <- function() { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_RELAY_URL }
AuthorizeNetSimData.jsetstatic_X_RELAY_URL <- function(jvalue) { AuthorizeNetSimData.jclinit(); AuthorizeNetSimData.jcell_X_RELAY_URL <<- jvalue; invisible(jvalue) }

AuthorizeNetSimData.jfields <- function(this) {
    invisible(NULL)
}

AuthorizeNetSimData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AuthorizeNetSimData.jfields(this)
    invisible(this)
}
AuthorizeNetSimData.jnew_0 <- function() { this <- JR.newObject(AuthorizeNetSimData.jclass); AuthorizeNetSimData.jinit_0(this); this }



