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
# package org.allbinary.business.context.modules.storefront.statistics.inventory

StoreFrontInventoryStatisticsData.jclass <- JR.newClass("StoreFrontInventoryStatisticsData", function() JObject.jclass, function() list(),
    list(NAME = NULL, NUMBEROFITEMS = NULL, TOTALVALUE = NULL), FALSE)
StoreFrontInventoryStatisticsData.jcell_instance <- NULL
StoreFrontInventoryStatisticsData.jclinitDone <- FALSE
StoreFrontInventoryStatisticsData.jclinit <- function() {
    if (!StoreFrontInventoryStatisticsData.jclinitDone) {
        StoreFrontInventoryStatisticsData.jclinitDone <<- TRUE
        StoreFrontInventoryStatisticsData.jcell_instance <<- StoreFrontInventoryStatisticsData.jnew_0()
    }
    invisible(NULL)
}
StoreFrontInventoryStatisticsData.jstatic_instance <- function() { StoreFrontInventoryStatisticsData.jclinit(); StoreFrontInventoryStatisticsData.jcell_instance }
StoreFrontInventoryStatisticsData.jsetstatic_instance <- function(jvalue) { StoreFrontInventoryStatisticsData.jclinit(); StoreFrontInventoryStatisticsData.jcell_instance <<- jvalue; invisible(jvalue) }

StoreFrontInventoryStatisticsData.jfields <- function(this) {
    this$NAME <- "STOREFRONT_INVENTORY_STATISTICS_NAME"
    this$NUMBEROFITEMS <- "STOREFRONT_INVENTORY_STATISTICS_NUMBER_OF_ITEMS"
    this$TOTALVALUE <- "STOREFRONT_INVENTORY_STATISTICS_TOTAL_VALUE"
    invisible(NULL)
}

StoreFrontInventoryStatisticsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontInventoryStatisticsData.jfields(this)
    invisible(this)
}
StoreFrontInventoryStatisticsData.jnew_0 <- function() { this <- JR.newObject(StoreFrontInventoryStatisticsData.jclass); StoreFrontInventoryStatisticsData.jinit_0(this); this }

StoreFrontInventoryStatisticsData.jm_getInstance_0 <- function() {
        return(StoreFrontInventoryStatisticsData.jstatic_instance())
}



