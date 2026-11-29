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
# package org.allbinary.business.user.commerce.inventory.order

OrderData.jclass <- JR.newClass("OrderData", function() JObject.jclass, function() list(),
    list(), FALSE)
OrderData.jcell_ORDERS <- NULL
OrderData.jcell_ORDER <- NULL
OrderData.jcell_ID <- NULL
OrderData.jcell_CUSTOMERCOMMENT <- NULL
OrderData.jcell_CUSTOMERCANCELCOMMENT <- NULL
OrderData.jcell_STORECOMMENT <- NULL
OrderData.jcell_STORECANCELCOMMENT <- NULL
OrderData.jclinitDone <- FALSE
OrderData.jclinit <- function() {
    if (!OrderData.jclinitDone) {
        OrderData.jclinitDone <<- TRUE
        OrderData.jcell_ORDERS <<- "ORDERS"
        OrderData.jcell_ORDER <<- "ORDER"
        OrderData.jcell_ID <<- "ORDER_ID"
        OrderData.jcell_CUSTOMERCOMMENT <<- "ORDER_CUSTOMER_COMMENT"
        OrderData.jcell_CUSTOMERCANCELCOMMENT <<- "ORDER_CUSTOMER_CANCEL_COMMENT"
        OrderData.jcell_STORECOMMENT <<- "ORDER_STORE_COMMENT"
        OrderData.jcell_STORECANCELCOMMENT <<- "ORDER_STORE_CANCEL_COMMENT"
    }
    invisible(NULL)
}
OrderData.jstatic_ORDERS <- function() { OrderData.jclinit(); OrderData.jcell_ORDERS }
OrderData.jsetstatic_ORDERS <- function(jvalue) { OrderData.jclinit(); OrderData.jcell_ORDERS <<- jvalue; invisible(jvalue) }
OrderData.jstatic_ORDER <- function() { OrderData.jclinit(); OrderData.jcell_ORDER }
OrderData.jsetstatic_ORDER <- function(jvalue) { OrderData.jclinit(); OrderData.jcell_ORDER <<- jvalue; invisible(jvalue) }
OrderData.jstatic_ID <- function() { OrderData.jclinit(); OrderData.jcell_ID }
OrderData.jsetstatic_ID <- function(jvalue) { OrderData.jclinit(); OrderData.jcell_ID <<- jvalue; invisible(jvalue) }
OrderData.jstatic_CUSTOMERCOMMENT <- function() { OrderData.jclinit(); OrderData.jcell_CUSTOMERCOMMENT }
OrderData.jsetstatic_CUSTOMERCOMMENT <- function(jvalue) { OrderData.jclinit(); OrderData.jcell_CUSTOMERCOMMENT <<- jvalue; invisible(jvalue) }
OrderData.jstatic_CUSTOMERCANCELCOMMENT <- function() { OrderData.jclinit(); OrderData.jcell_CUSTOMERCANCELCOMMENT }
OrderData.jsetstatic_CUSTOMERCANCELCOMMENT <- function(jvalue) { OrderData.jclinit(); OrderData.jcell_CUSTOMERCANCELCOMMENT <<- jvalue; invisible(jvalue) }
OrderData.jstatic_STORECOMMENT <- function() { OrderData.jclinit(); OrderData.jcell_STORECOMMENT }
OrderData.jsetstatic_STORECOMMENT <- function(jvalue) { OrderData.jclinit(); OrderData.jcell_STORECOMMENT <<- jvalue; invisible(jvalue) }
OrderData.jstatic_STORECANCELCOMMENT <- function() { OrderData.jclinit(); OrderData.jcell_STORECANCELCOMMENT }
OrderData.jsetstatic_STORECANCELCOMMENT <- function(jvalue) { OrderData.jclinit(); OrderData.jcell_STORECANCELCOMMENT <<- jvalue; invisible(jvalue) }

OrderData.jfields <- function(this) {
    invisible(NULL)
}
OrderData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderData.jfields(this)
    invisible(this)
}
OrderData.jnew_0 <- function() { this <- JR.newObject(OrderData.jclass); OrderData.jinit_0(this); this }



