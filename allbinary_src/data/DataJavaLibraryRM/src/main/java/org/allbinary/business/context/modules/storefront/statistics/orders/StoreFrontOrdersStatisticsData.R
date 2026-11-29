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
# package org.allbinary.business.context.modules.storefront.statistics.orders

StoreFrontOrdersStatisticsData.jclass <- JR.newClass("StoreFrontOrdersStatisticsData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
StoreFrontOrdersStatisticsData.jcell_instance <- NULL
StoreFrontOrdersStatisticsData.jclinitDone <- FALSE
StoreFrontOrdersStatisticsData.jclinit <- function() {
    if (!StoreFrontOrdersStatisticsData.jclinitDone) {
        StoreFrontOrdersStatisticsData.jclinitDone <<- TRUE
        StoreFrontOrdersStatisticsData.jcell_instance <<- StoreFrontOrdersStatisticsData.jnew_0()
    }
    invisible(NULL)
}
StoreFrontOrdersStatisticsData.jstatic_instance <- function() { StoreFrontOrdersStatisticsData.jclinit(); StoreFrontOrdersStatisticsData.jcell_instance }
StoreFrontOrdersStatisticsData.jsetstatic_instance <- function(jvalue) { StoreFrontOrdersStatisticsData.jclinit(); StoreFrontOrdersStatisticsData.jcell_instance <<- jvalue; invisible(jvalue) }

StoreFrontOrdersStatisticsData.jfields <- function(this) {
    this$NAME <- "STOREFRONT_ORDERS_STATISTICS_NAME"
    invisible(NULL)
}

StoreFrontOrdersStatisticsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontOrdersStatisticsData.jfields(this)
    invisible(this)
}
StoreFrontOrdersStatisticsData.jnew_0 <- function() { this <- JR.newObject(StoreFrontOrdersStatisticsData.jclass); StoreFrontOrdersStatisticsData.jinit_0(this); this }

StoreFrontOrdersStatisticsData.jm_getInstance_0 <- function() {
        return(StoreFrontOrdersStatisticsData.jstatic_instance())
}



