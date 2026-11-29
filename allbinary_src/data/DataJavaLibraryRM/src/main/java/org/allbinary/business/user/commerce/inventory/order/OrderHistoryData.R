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

OrderHistoryData.jclass <- JR.newClass("OrderHistoryData", function() JObject.jclass, function() list(),
    list(), FALSE)
OrderHistoryData.jcell_MAXIDLEN <- 0
OrderHistoryData.jcell_DATEDELTA <- NULL
OrderHistoryData.jcell_DATETYPE <- NULL
OrderHistoryData.jcell_TYPELONG <- NULL
OrderHistoryData.jcell_TYPECAESAR <- NULL
OrderHistoryData.jcell_TODATE <- NULL
OrderHistoryData.jcell_FROMHOUR <- NULL
OrderHistoryData.jcell_FROMDAY <- NULL
OrderHistoryData.jcell_FROMMONTH <- NULL
OrderHistoryData.jcell_FROMYEAR <- NULL
OrderHistoryData.jcell_TOHOUR <- NULL
OrderHistoryData.jcell_TODAY <- NULL
OrderHistoryData.jcell_TOMONTH <- NULL
OrderHistoryData.jcell_TOYEAR <- NULL
OrderHistoryData.jcell_ORDERHISTORY <- NULL
OrderHistoryData.jcell_SHIPPEDDATE <- NULL
OrderHistoryData.jcell_ORDERDATE <- NULL
OrderHistoryData.jcell_TRANSDATE <- NULL
OrderHistoryData.jcell_CANCELDATE <- NULL
OrderHistoryData.jcell_SHIPPEDDATEFORMATTED <- NULL
OrderHistoryData.jcell_ORDERDATEFORMATTED <- NULL
OrderHistoryData.jcell_TRANSDATEFORMATTED <- NULL
OrderHistoryData.jcell_CANCELDATEFORMATTED <- NULL
OrderHistoryData.jcell_SUBTOTAL <- NULL
OrderHistoryData.jcell_SHIPPINGCOST <- NULL
OrderHistoryData.jcell_TAX <- NULL
OrderHistoryData.jcell_TOTAL <- NULL
OrderHistoryData.jcell_CANCELINFO <- NULL
OrderHistoryData.jcell_CANCELTYPE <- NULL
OrderHistoryData.jcell_STATUS <- NULL
OrderHistoryData.jcell_PREPROCESSINGNAME <- NULL
OrderHistoryData.jcell_PROCESSINGNAME <- NULL
OrderHistoryData.jcell_CANCELLEDNAME <- NULL
OrderHistoryData.jcell_PARTIALLYSHIPPEDNAME <- NULL
OrderHistoryData.jcell_SHIPPEDNAME <- NULL
OrderHistoryData.jcell_PREPROCESSING <- NULL
OrderHistoryData.jcell_PROCESSING <- NULL
OrderHistoryData.jcell_CANCELLED <- NULL
OrderHistoryData.jcell_PARTIALLYSHIPPED <- NULL
OrderHistoryData.jcell_SHIPPED <- NULL
OrderHistoryData.jcell_SETSTATUS <- NULL
OrderHistoryData.jclinitDone <- FALSE
OrderHistoryData.jclinit <- function() {
    if (!OrderHistoryData.jclinitDone) {
        OrderHistoryData.jclinitDone <<- TRUE
        OrderHistoryData.jcell_MAXIDLEN <<- 19
        OrderHistoryData.jcell_DATEDELTA <<- "DATE_DELTA"
        OrderHistoryData.jcell_DATETYPE <<- "DATE_TYPE"
        OrderHistoryData.jcell_TYPELONG <<- "TYPE_LONG"
        OrderHistoryData.jcell_TYPECAESAR <<- "TYPE_CAESAR"
        OrderHistoryData.jcell_TODATE <<- "TO_DATE"
        OrderHistoryData.jcell_FROMHOUR <<- "FROM_HOUR"
        OrderHistoryData.jcell_FROMDAY <<- "FROM_DAY"
        OrderHistoryData.jcell_FROMMONTH <<- "FROM_MONTH"
        OrderHistoryData.jcell_FROMYEAR <<- "FROM_YEAR"
        OrderHistoryData.jcell_TOHOUR <<- "TO_HOUR"
        OrderHistoryData.jcell_TODAY <<- "TO_DAY"
        OrderHistoryData.jcell_TOMONTH <<- "TO_MONTH"
        OrderHistoryData.jcell_TOYEAR <<- "TO_YEAR"
        OrderHistoryData.jcell_ORDERHISTORY <<- "ORDERHISTORY"
        OrderHistoryData.jcell_SHIPPEDDATE <<- "ORDERHISTORY_SHIPPED_DATE"
        OrderHistoryData.jcell_ORDERDATE <<- "ORDERHISTORY_ORDER_DATE"
        OrderHistoryData.jcell_TRANSDATE <<- "ORDERHISTORY_TRANS_DATE"
        OrderHistoryData.jcell_CANCELDATE <<- "ORDERHISTORY_CANCEL_DATE"
        OrderHistoryData.jcell_SHIPPEDDATEFORMATTED <<- "ORDERHISTORY_SHIPPED_DATE_FORMATTED"
        OrderHistoryData.jcell_ORDERDATEFORMATTED <<- "ORDERHISTORY_ORDER_DATE_FORMATTED"
        OrderHistoryData.jcell_TRANSDATEFORMATTED <<- "ORDERHISTORY_TRANS_DATE_FORMATTED"
        OrderHistoryData.jcell_CANCELDATEFORMATTED <<- "ORDERHISTORY_CANCEL_DATE_FORMATTED"
        OrderHistoryData.jcell_SUBTOTAL <<- "ORDERHISTORY_SUB_TOTAL"
        OrderHistoryData.jcell_SHIPPINGCOST <<- "ORDERHISTORY_SHIPPING_COST"
        OrderHistoryData.jcell_TAX <<- "ORDERHISTORY_TAX"
        OrderHistoryData.jcell_TOTAL <<- "ORDERHISTORY_TOTAL"
        OrderHistoryData.jcell_CANCELINFO <<- "ORDERHISTORY_CANCEL_INFO"
        OrderHistoryData.jcell_CANCELTYPE <<- "ORDERHISTORY_CANCEL_TYPE"
        OrderHistoryData.jcell_STATUS <<- "ORDERHISTORY_STATUS"
        OrderHistoryData.jcell_PREPROCESSINGNAME <<- "PREPROCESSING"
        OrderHistoryData.jcell_PROCESSINGNAME <<- "PROCESSING"
        OrderHistoryData.jcell_CANCELLEDNAME <<- "CANCELLED"
        OrderHistoryData.jcell_PARTIALLYSHIPPEDNAME <<- "PARTIALLYSHIPPED"
        OrderHistoryData.jcell_SHIPPEDNAME <<- "SHIPPED"
        OrderHistoryData.jcell_PREPROCESSING <<- "Order Preprocessing"
        OrderHistoryData.jcell_PROCESSING <<- "Order Processing"
        OrderHistoryData.jcell_CANCELLED <<- "Order Cancelled"
        OrderHistoryData.jcell_PARTIALLYSHIPPED <<- "Order Partially Shipped"
        OrderHistoryData.jcell_SHIPPED <<- "Order Shipped"
        OrderHistoryData.jcell_SETSTATUS <<- "Set Status"
    }
    invisible(NULL)
}
OrderHistoryData.jstatic_MAXIDLEN <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_MAXIDLEN }
OrderHistoryData.jsetstatic_MAXIDLEN <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_MAXIDLEN <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_DATEDELTA <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_DATEDELTA }
OrderHistoryData.jsetstatic_DATEDELTA <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_DATEDELTA <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_DATETYPE <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_DATETYPE }
OrderHistoryData.jsetstatic_DATETYPE <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_DATETYPE <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_TYPELONG <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TYPELONG }
OrderHistoryData.jsetstatic_TYPELONG <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TYPELONG <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_TYPECAESAR <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TYPECAESAR }
OrderHistoryData.jsetstatic_TYPECAESAR <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TYPECAESAR <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_TODATE <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TODATE }
OrderHistoryData.jsetstatic_TODATE <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TODATE <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_FROMHOUR <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_FROMHOUR }
OrderHistoryData.jsetstatic_FROMHOUR <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_FROMHOUR <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_FROMDAY <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_FROMDAY }
OrderHistoryData.jsetstatic_FROMDAY <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_FROMDAY <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_FROMMONTH <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_FROMMONTH }
OrderHistoryData.jsetstatic_FROMMONTH <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_FROMMONTH <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_FROMYEAR <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_FROMYEAR }
OrderHistoryData.jsetstatic_FROMYEAR <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_FROMYEAR <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_TOHOUR <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TOHOUR }
OrderHistoryData.jsetstatic_TOHOUR <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TOHOUR <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_TODAY <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TODAY }
OrderHistoryData.jsetstatic_TODAY <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TODAY <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_TOMONTH <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TOMONTH }
OrderHistoryData.jsetstatic_TOMONTH <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TOMONTH <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_TOYEAR <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TOYEAR }
OrderHistoryData.jsetstatic_TOYEAR <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TOYEAR <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_ORDERHISTORY <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_ORDERHISTORY }
OrderHistoryData.jsetstatic_ORDERHISTORY <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_ORDERHISTORY <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_SHIPPEDDATE <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SHIPPEDDATE }
OrderHistoryData.jsetstatic_SHIPPEDDATE <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SHIPPEDDATE <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_ORDERDATE <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_ORDERDATE }
OrderHistoryData.jsetstatic_ORDERDATE <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_ORDERDATE <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_TRANSDATE <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TRANSDATE }
OrderHistoryData.jsetstatic_TRANSDATE <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TRANSDATE <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_CANCELDATE <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_CANCELDATE }
OrderHistoryData.jsetstatic_CANCELDATE <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_CANCELDATE <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_SHIPPEDDATEFORMATTED <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SHIPPEDDATEFORMATTED }
OrderHistoryData.jsetstatic_SHIPPEDDATEFORMATTED <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SHIPPEDDATEFORMATTED <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_ORDERDATEFORMATTED <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_ORDERDATEFORMATTED }
OrderHistoryData.jsetstatic_ORDERDATEFORMATTED <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_ORDERDATEFORMATTED <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_TRANSDATEFORMATTED <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TRANSDATEFORMATTED }
OrderHistoryData.jsetstatic_TRANSDATEFORMATTED <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TRANSDATEFORMATTED <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_CANCELDATEFORMATTED <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_CANCELDATEFORMATTED }
OrderHistoryData.jsetstatic_CANCELDATEFORMATTED <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_CANCELDATEFORMATTED <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_SUBTOTAL <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SUBTOTAL }
OrderHistoryData.jsetstatic_SUBTOTAL <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SUBTOTAL <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_SHIPPINGCOST <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SHIPPINGCOST }
OrderHistoryData.jsetstatic_SHIPPINGCOST <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SHIPPINGCOST <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_TAX <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TAX }
OrderHistoryData.jsetstatic_TAX <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TAX <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_TOTAL <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TOTAL }
OrderHistoryData.jsetstatic_TOTAL <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_TOTAL <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_CANCELINFO <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_CANCELINFO }
OrderHistoryData.jsetstatic_CANCELINFO <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_CANCELINFO <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_CANCELTYPE <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_CANCELTYPE }
OrderHistoryData.jsetstatic_CANCELTYPE <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_CANCELTYPE <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_STATUS <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_STATUS }
OrderHistoryData.jsetstatic_STATUS <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_STATUS <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_PREPROCESSINGNAME <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_PREPROCESSINGNAME }
OrderHistoryData.jsetstatic_PREPROCESSINGNAME <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_PREPROCESSINGNAME <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_PROCESSINGNAME <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_PROCESSINGNAME }
OrderHistoryData.jsetstatic_PROCESSINGNAME <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_PROCESSINGNAME <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_CANCELLEDNAME <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_CANCELLEDNAME }
OrderHistoryData.jsetstatic_CANCELLEDNAME <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_CANCELLEDNAME <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_PARTIALLYSHIPPEDNAME <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_PARTIALLYSHIPPEDNAME }
OrderHistoryData.jsetstatic_PARTIALLYSHIPPEDNAME <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_PARTIALLYSHIPPEDNAME <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_SHIPPEDNAME <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SHIPPEDNAME }
OrderHistoryData.jsetstatic_SHIPPEDNAME <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SHIPPEDNAME <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_PREPROCESSING <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_PREPROCESSING }
OrderHistoryData.jsetstatic_PREPROCESSING <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_PREPROCESSING <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_PROCESSING <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_PROCESSING }
OrderHistoryData.jsetstatic_PROCESSING <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_PROCESSING <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_CANCELLED <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_CANCELLED }
OrderHistoryData.jsetstatic_CANCELLED <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_CANCELLED <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_PARTIALLYSHIPPED <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_PARTIALLYSHIPPED }
OrderHistoryData.jsetstatic_PARTIALLYSHIPPED <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_PARTIALLYSHIPPED <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_SHIPPED <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SHIPPED }
OrderHistoryData.jsetstatic_SHIPPED <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SHIPPED <<- jvalue; invisible(jvalue) }
OrderHistoryData.jstatic_SETSTATUS <- function() { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SETSTATUS }
OrderHistoryData.jsetstatic_SETSTATUS <- function(jvalue) { OrderHistoryData.jclinit(); OrderHistoryData.jcell_SETSTATUS <<- jvalue; invisible(jvalue) }

OrderHistoryData.jfields <- function(this) {
    invisible(NULL)
}
OrderHistoryData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderHistoryData.jfields(this)
    invisible(this)
}
OrderHistoryData.jnew_0 <- function() { this <- JR.newObject(OrderHistoryData.jclass); OrderHistoryData.jinit_0(this); this }



