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

StoreFrontInventoryStatistics.jclass <- JR.newClass("StoreFrontInventoryStatistics", function() JObject.jclass, function() list(StoreFrontInventoryStatisticsInterface.jclass),
    list(totalNumberOfItems = 0, totalInventorySaleValueMoney = NULL), FALSE)
StoreFrontInventoryStatistics.jclinitDone <- FALSE
StoreFrontInventoryStatistics.jclinit <- function() {
    if (!StoreFrontInventoryStatistics.jclinitDone) {
        StoreFrontInventoryStatistics.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontInventoryStatistics.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

StoreFrontInventoryStatistics.jinit_1 <- function(this, storeFrontInterface) {
    JObject.jinit_0(this)
    StoreFrontInventoryStatistics.jfields(this)
        this$totalInventorySaleValueMoney <- Money.jnew_0()
        inventoryEntityInterface <- JR.send(InventoryEntityFactory.jm_getInstance_0(), "jm_getInventoryEntityInstance_0")
        itemVector <- JR.send(inventoryEntityInterface, "jm_getItems_1", storeFrontInterface)
        size <- JR.send(itemVector, "jm_size_0")
        {
            index <- 0
            while (index < size) {
            itemInterface <- JR.send(itemVector, "jm_get_1", index)
            numberInStock <- JR.send(Integer.jm_valueOf_1(JR.send(itemInterface, "jm_getNumber_0")), "jm_intValue_0")
            this$totalNumberOfItems <- JR.i64(this$totalNumberOfItems + numberInStock)
            itemPriceMoney <- JR.send(itemInterface, "jm_getPrice_0")
            JR.send(itemPriceMoney, "jm_multiply_1", numberInStock)
            JR.send(this$totalInventorySaleValueMoney, "jm_add_1", JR.toString(itemPriceMoney))
                index <- JR.i32(index + 1)
            }
        }
    invisible(this)
}
StoreFrontInventoryStatistics.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFrontInventoryStatistics.jclass); StoreFrontInventoryStatistics.jinit_1(this, jp1); this }

StoreFrontInventoryStatistics.jvm_getNumber_0 <- function(this) {
        return(this$totalNumberOfItems)
}
JR.defineMethod(StoreFrontInventoryStatistics.jclass, "jm_getNumber_0", StoreFrontInventoryStatistics.jvm_getNumber_0)

StoreFrontInventoryStatistics.jvm_getTotal_0 <- function(this) {
        return(this$totalInventorySaleValueMoney)
}
JR.defineMethod(StoreFrontInventoryStatistics.jclass, "jm_getTotal_0", StoreFrontInventoryStatistics.jvm_getTotal_0)

StoreFrontInventoryStatistics.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        JR.send(hashMap, "jm_put_2", JR.get(StoreFrontInventoryStatisticsData.jm_getInstance_0(), "NUMBEROFITEMS"), JR.toString(JR.send(this, "jm_getNumber_0")))
        JR.send(hashMap, "jm_put_2", JR.get(StoreFrontInventoryStatisticsData.jm_getInstance_0(), "TOTALVALUE"), JR.toString(JR.send(this, "jm_getTotal_0")))
        return(hashMap)
}
JR.defineMethod(StoreFrontInventoryStatistics.jclass, "jm_toHashMap_0", StoreFrontInventoryStatistics.jvm_toHashMap_0)

StoreFrontInventoryStatistics.jvm_toVector_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(StoreFrontInventoryStatistics.jclass, "jm_toVector_0", StoreFrontInventoryStatistics.jvm_toVector_0)

StoreFrontInventoryStatistics.jvm_getKey_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(StoreFrontInventoryStatistics.jclass, "jm_getKey_0", StoreFrontInventoryStatistics.jvm_getKey_0)



