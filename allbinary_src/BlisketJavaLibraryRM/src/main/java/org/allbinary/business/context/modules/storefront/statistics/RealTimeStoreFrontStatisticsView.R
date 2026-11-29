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

RealTimeStoreFrontStatisticsView.jclass <- JR.newClass("RealTimeStoreFrontStatisticsView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(storeFrontStatisticsInterface = NULL, userRole = NULL), FALSE)
RealTimeStoreFrontStatisticsView.jclinitDone <- FALSE
RealTimeStoreFrontStatisticsView.jclinit <- function() {
    if (!RealTimeStoreFrontStatisticsView.jclinitDone) {
        RealTimeStoreFrontStatisticsView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

RealTimeStoreFrontStatisticsView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

RealTimeStoreFrontStatisticsView.jinit_2 <- function(this, storeFrontStatisticsInterface, userRole) {
    JObject.jinit_0(this)
    RealTimeStoreFrontStatisticsView.jfields(this)
        this$storeFrontStatisticsInterface <- storeFrontStatisticsInterface
        this$userRole <- userRole
    invisible(this)
}
RealTimeStoreFrontStatisticsView.jnew_2 <- function(jp1, jp2) { this <- JR.newObject(RealTimeStoreFrontStatisticsView.jclass); RealTimeStoreFrontStatisticsView.jinit_2(this, jp1, jp2); this }

RealTimeStoreFrontStatisticsView.jvm_toXmlNode_1 <- function(this, document) {
        node <- JR.send(document, "jm_createElement_1", JR.get(StoreFrontStatisticsData.jm_getInstance_0(), "NAME"))
        storeFrontAdvertisementsStatisticsInterface <- JR.send(this$storeFrontStatisticsInterface, "jm_getAdvertisements_0")
        storeFrontAdvertisementsStatisticsDomNodeInterface <- StoreFrontAdvertisementsStatisticsView.jnew_1(storeFrontAdvertisementsStatisticsInterface)
        JR.send(node, "jm_appendChild_1", JR.send(storeFrontAdvertisementsStatisticsDomNodeInterface, "jm_toXmlNode_1", document))
        storeFrontInventoryStatisticsInterface <- JR.send(this$storeFrontStatisticsInterface, "jm_getInventory_0")
        storeFrontInventoryStatisticsDomNodeInterface <- StoreFrontInventoryStatisticsView.jnew_1(storeFrontInventoryStatisticsInterface)
        JR.send(node, "jm_appendChild_1", JR.send(storeFrontInventoryStatisticsDomNodeInterface, "jm_toXmlNode_1", document))
        storeFrontOrdersHistoryStatisticsInterface <- JR.send(this$storeFrontStatisticsInterface, "jm_getOrders_0")
        storeFrontOrdersHistoryStatisticsDomNodeInterface <- StoreFrontOrdersHistoryStatisticsView.jnew_1(storeFrontOrdersHistoryStatisticsInterface)
        JR.send(node, "jm_appendChild_1", JR.send(storeFrontOrdersHistoryStatisticsDomNodeInterface, "jm_toXmlNode_1", document))
        if (JR.same(this$userRole, JR.get(UserRoleFactory.jm_getInstance_0(), "ADMINISTRATOR"))) {
            storeFrontUsersStatisticsInterface <- JR.send(this$storeFrontStatisticsInterface, "jm_getUsers_0")
            storeFrontUsersStatisticsDomNodeInterface <- StoreFrontUsersStatisticsView.jnew_1(storeFrontUsersStatisticsInterface)
            JR.send(node, "jm_appendChild_1", JR.send(storeFrontUsersStatisticsDomNodeInterface, "jm_toXmlNode_1", document))
        }
        return(node)
}
JR.defineMethod(RealTimeStoreFrontStatisticsView.jclass, "jm_toXmlNode_1", RealTimeStoreFrontStatisticsView.jvm_toXmlNode_1)



