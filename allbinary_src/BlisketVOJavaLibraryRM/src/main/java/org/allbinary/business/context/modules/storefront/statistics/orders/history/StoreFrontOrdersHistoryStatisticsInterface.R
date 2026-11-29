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

StoreFrontOrdersHistoryStatisticsInterface.jclass <- JR.newClass("StoreFrontOrdersHistoryStatisticsInterface", function() NULL, function() list(TableMappingInterface.jclass),
    list(), TRUE)
StoreFrontOrdersHistoryStatisticsInterface.jclinitDone <- FALSE
StoreFrontOrdersHistoryStatisticsInterface.jclinit <- function() {
    if (!StoreFrontOrdersHistoryStatisticsInterface.jclinitDone) {
        StoreFrontOrdersHistoryStatisticsInterface.jclinitDone <<- TRUE
    }
    invisible(NULL)
}
JR.declareMethod(StoreFrontOrdersHistoryStatisticsInterface.jclass, "jm_getNumberOfOrders_0")
JR.declareMethod(StoreFrontOrdersHistoryStatisticsInterface.jclass, "jm_getSubTotal_0")
JR.declareMethod(StoreFrontOrdersHistoryStatisticsInterface.jclass, "jm_getShippingCost_0")
JR.declareMethod(StoreFrontOrdersHistoryStatisticsInterface.jclass, "jm_getTaxes_0")
JR.declareMethod(StoreFrontOrdersHistoryStatisticsInterface.jclass, "jm_getTotal_0")



