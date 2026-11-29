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

StoreFrontOrdersHistoryStatistics.jclass <- JR.newClass("StoreFrontOrdersHistoryStatistics", function() JObject.jclass, function() list(StoreFrontOrdersHistoryStatisticsInterface.jclass),
    list(numberOfOrdersLong = NULL, subTotalMoney = NULL, shippingCostMoney = NULL, taxesMoney = NULL, totalMoney = NULL), FALSE)
StoreFrontOrdersHistoryStatistics.jclinitDone <- FALSE
StoreFrontOrdersHistoryStatistics.jclinit <- function() {
    if (!StoreFrontOrdersHistoryStatistics.jclinitDone) {
        StoreFrontOrdersHistoryStatistics.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontOrdersHistoryStatistics.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

StoreFrontOrdersHistoryStatistics.jinit_1 <- function(this, storeFrontInterface) {
    JObject.jinit_0(this)
    StoreFrontOrdersHistoryStatistics.jfields(this)
        this$subTotalMoney <- Money.jnew_0()
        this$shippingCostMoney <- Money.jnew_0()
        this$taxesMoney <- Money.jnew_0()
        this$totalMoney <- Money.jnew_0()
        orderHistoryEntityInterface <- OrderHistoryEntityFactory.jm_getInstance_0()
        orderHistoryInterfaceVector <- JR.send(orderHistoryEntityInterface, "jm_getStoreOrders_1", storeFrontInterface)
        numberOfOrders <- 0
        orderHistoryInterface <- NULL
        size <- JR.send(orderHistoryInterfaceVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            orderHistoryInterface <- JR.send(orderHistoryInterfaceVector, "jm_get_1", index)
            numberOfOrders <- JR.i64(numberOfOrders + 1)
            JR.send(this$subTotalMoney, "jm_add_1", JR.send(orderHistoryInterface, "jm_getSubTotal_0"))
            JR.send(this$shippingCostMoney, "jm_add_1", JR.send(orderHistoryInterface, "jm_getShippingCost_0"))
            JR.send(this$taxesMoney, "jm_add_1", JR.send(orderHistoryInterface, "jm_getTaxes_0"))
            JR.send(this$totalMoney, "jm_add_1", JR.send(orderHistoryInterface, "jm_getTotal_0"))
                index <- JR.i32(index + 1)
            }
        }
        this$numberOfOrdersLong <- numberOfOrders
    invisible(this)
}
StoreFrontOrdersHistoryStatistics.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFrontOrdersHistoryStatistics.jclass); StoreFrontOrdersHistoryStatistics.jinit_1(this, jp1); this }

StoreFrontOrdersHistoryStatistics.jvm_getNumberOfOrders_0 <- function(this) {
        return(this$numberOfOrdersLong)
}
JR.defineMethod(StoreFrontOrdersHistoryStatistics.jclass, "jm_getNumberOfOrders_0", StoreFrontOrdersHistoryStatistics.jvm_getNumberOfOrders_0)

StoreFrontOrdersHistoryStatistics.jvm_getSubTotal_0 <- function(this) {
        return(this$subTotalMoney)
}
JR.defineMethod(StoreFrontOrdersHistoryStatistics.jclass, "jm_getSubTotal_0", StoreFrontOrdersHistoryStatistics.jvm_getSubTotal_0)

StoreFrontOrdersHistoryStatistics.jvm_getShippingCost_0 <- function(this) {
        return(this$shippingCostMoney)
}
JR.defineMethod(StoreFrontOrdersHistoryStatistics.jclass, "jm_getShippingCost_0", StoreFrontOrdersHistoryStatistics.jvm_getShippingCost_0)

StoreFrontOrdersHistoryStatistics.jvm_getTaxes_0 <- function(this) {
        return(this$taxesMoney)
}
JR.defineMethod(StoreFrontOrdersHistoryStatistics.jclass, "jm_getTaxes_0", StoreFrontOrdersHistoryStatistics.jvm_getTaxes_0)

StoreFrontOrdersHistoryStatistics.jvm_getTotal_0 <- function(this) {
        return(this$totalMoney)
}
JR.defineMethod(StoreFrontOrdersHistoryStatistics.jclass, "jm_getTotal_0", StoreFrontOrdersHistoryStatistics.jvm_getTotal_0)

StoreFrontOrdersHistoryStatistics.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        storeFrontOrdersHistoryStatisticsData <- StoreFrontOrdersHistoryStatisticsData.jm_getInstance_0()
        JR.send(hashMap, "jm_put_2", JR.get(storeFrontOrdersHistoryStatisticsData, "NUMBEROFORDERS"), JR.toString(JR.send(this, "jm_getNumberOfOrders_0")))
        JR.send(hashMap, "jm_put_2", JR.get(storeFrontOrdersHistoryStatisticsData, "SUBTOTAL"), JR.toString(JR.send(this, "jm_getSubTotal_0")))
        JR.send(hashMap, "jm_put_2", JR.get(storeFrontOrdersHistoryStatisticsData, "SHIPPINGCOST"), JR.toString(JR.send(this, "jm_getShippingCost_0")))
        JR.send(hashMap, "jm_put_2", JR.get(storeFrontOrdersHistoryStatisticsData, "TAXES"), JR.toString(JR.send(this, "jm_getTaxes_0")))
        JR.send(hashMap, "jm_put_2", JR.get(storeFrontOrdersHistoryStatisticsData, "TOTAL"), JR.toString(JR.send(this, "jm_getTotal_0")))
        return(hashMap)
}
JR.defineMethod(StoreFrontOrdersHistoryStatistics.jclass, "jm_toHashMap_0", StoreFrontOrdersHistoryStatistics.jvm_toHashMap_0)

StoreFrontOrdersHistoryStatistics.jvm_toVector_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(StoreFrontOrdersHistoryStatistics.jclass, "jm_toVector_0", StoreFrontOrdersHistoryStatistics.jvm_toVector_0)

StoreFrontOrdersHistoryStatistics.jvm_getKey_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(StoreFrontOrdersHistoryStatistics.jclass, "jm_getKey_0", StoreFrontOrdersHistoryStatistics.jvm_getKey_0)



