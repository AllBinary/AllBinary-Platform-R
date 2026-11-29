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
# package org.allbinary.business.context.modules.storefront.statistics.orders.history

StoreFrontOrdersHistoryStatisticsData.jclass <- JR.newClass("StoreFrontOrdersHistoryStatisticsData", function() JObject.jclass, function() list(),
    list(NAME = NULL, NUMBEROFORDERS = NULL, SUBTOTAL = NULL, SHIPPINGCOST = NULL, TAXES = NULL, TOTAL = NULL), FALSE)
StoreFrontOrdersHistoryStatisticsData.jcell_instance <- NULL
StoreFrontOrdersHistoryStatisticsData.jclinitDone <- FALSE
StoreFrontOrdersHistoryStatisticsData.jclinit <- function() {
    if (!StoreFrontOrdersHistoryStatisticsData.jclinitDone) {
        StoreFrontOrdersHistoryStatisticsData.jclinitDone <<- TRUE
        StoreFrontOrdersHistoryStatisticsData.jcell_instance <<- StoreFrontOrdersHistoryStatisticsData.jnew_0()
    }
    invisible(NULL)
}
StoreFrontOrdersHistoryStatisticsData.jstatic_instance <- function() { StoreFrontOrdersHistoryStatisticsData.jclinit(); StoreFrontOrdersHistoryStatisticsData.jcell_instance }
StoreFrontOrdersHistoryStatisticsData.jsetstatic_instance <- function(jvalue) { StoreFrontOrdersHistoryStatisticsData.jclinit(); StoreFrontOrdersHistoryStatisticsData.jcell_instance <<- jvalue; invisible(jvalue) }

StoreFrontOrdersHistoryStatisticsData.jfields <- function(this) {
    this$NAME <- "STOREFRONT_ORDERS_HISTORY_STATISTICS_NAME"
    this$NUMBEROFORDERS <- "STOREFRONT_ORDERS_HISTORY_STATISTICS_NUMBER_OF_ORDERS"
    this$SUBTOTAL <- "STOREFRONT_ORDERS_HISTORY_STATISTICS_SUBTOTAL"
    this$SHIPPINGCOST <- "STOREFRONT_ORDERS_HISTORY_STATISTICS_SHIPPINGCOST"
    this$TAXES <- "STOREFRONT_ORDERS_HISTORY_STATISTICS_TAXES"
    this$TOTAL <- "STOREFRONT_ORDERS_HISTORY_STATISTICS_TOTAL"
    invisible(NULL)
}

StoreFrontOrdersHistoryStatisticsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontOrdersHistoryStatisticsData.jfields(this)
    invisible(this)
}
StoreFrontOrdersHistoryStatisticsData.jnew_0 <- function() { this <- JR.newObject(StoreFrontOrdersHistoryStatisticsData.jclass); StoreFrontOrdersHistoryStatisticsData.jinit_0(this); this }

StoreFrontOrdersHistoryStatisticsData.jm_getInstance_0 <- function() {
        return(StoreFrontOrdersHistoryStatisticsData.jstatic_instance())
}



