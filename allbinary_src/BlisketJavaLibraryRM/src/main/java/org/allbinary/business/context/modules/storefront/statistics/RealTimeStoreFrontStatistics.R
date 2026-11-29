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
# package org.allbinary.business.context.modules.storefront.statistics

RealTimeStoreFrontStatistics.jclass <- JR.newClass("RealTimeStoreFrontStatistics", function() JObject.jclass, function() list(StoreFrontStatisticsInterface.jclass),
    list(storeFrontAdvertisementsStatisticsInterface = NULL, storeFrontUsersStatisticsInterface = NULL, storeFrontInventoryStatisticsInterface = NULL, storeFrontOrderHistoryStatisticsInterface = NULL), FALSE)
RealTimeStoreFrontStatistics.jclinitDone <- FALSE
RealTimeStoreFrontStatistics.jclinit <- function() {
    if (!RealTimeStoreFrontStatistics.jclinitDone) {
        RealTimeStoreFrontStatistics.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RealTimeStoreFrontStatistics.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RealTimeStoreFrontStatistics.jinit_1 <- function(this, storeFrontInterface) {
    JObject.jinit_0(this)
    RealTimeStoreFrontStatistics.jfields(this)
        this$storeFrontAdvertisementsStatisticsInterface <- StoreFrontAdvertisementsStatistics.jnew_1(storeFrontInterface)
        this$storeFrontUsersStatisticsInterface <- StoreFrontUsersStatistics.jnew_1(storeFrontInterface)
        this$storeFrontInventoryStatisticsInterface <- StoreFrontInventoryStatistics.jnew_1(storeFrontInterface)
        this$storeFrontOrderHistoryStatisticsInterface <- StoreFrontOrdersHistoryStatistics.jnew_1(storeFrontInterface)
    invisible(this)
}
RealTimeStoreFrontStatistics.jnew_1 <- function(jp1) { this <- JR.newObject(RealTimeStoreFrontStatistics.jclass); RealTimeStoreFrontStatistics.jinit_1(this, jp1); this }

RealTimeStoreFrontStatistics.jvm_getAdvertisements_0 <- function(this) {
        return(this$storeFrontAdvertisementsStatisticsInterface)
}
JR.defineMethod(RealTimeStoreFrontStatistics.jclass, "jm_getAdvertisements_0", RealTimeStoreFrontStatistics.jvm_getAdvertisements_0)

RealTimeStoreFrontStatistics.jvm_getUsers_0 <- function(this) {
        return(this$storeFrontUsersStatisticsInterface)
}
JR.defineMethod(RealTimeStoreFrontStatistics.jclass, "jm_getUsers_0", RealTimeStoreFrontStatistics.jvm_getUsers_0)

RealTimeStoreFrontStatistics.jvm_getInventory_0 <- function(this) {
        return(this$storeFrontInventoryStatisticsInterface)
}
JR.defineMethod(RealTimeStoreFrontStatistics.jclass, "jm_getInventory_0", RealTimeStoreFrontStatistics.jvm_getInventory_0)

RealTimeStoreFrontStatistics.jvm_getOrders_0 <- function(this) {
        return(this$storeFrontOrderHistoryStatisticsInterface)
}
JR.defineMethod(RealTimeStoreFrontStatistics.jclass, "jm_getOrders_0", RealTimeStoreFrontStatistics.jvm_getOrders_0)



