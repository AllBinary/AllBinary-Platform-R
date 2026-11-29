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

StoreFrontOrdersHistoryStatisticsView.jclass <- JR.newClass("StoreFrontOrdersHistoryStatisticsView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(storeFrontOrdersHistoryStatisticsInterface = NULL), FALSE)
StoreFrontOrdersHistoryStatisticsView.jclinitDone <- FALSE
StoreFrontOrdersHistoryStatisticsView.jclinit <- function() {
    if (!StoreFrontOrdersHistoryStatisticsView.jclinitDone) {
        StoreFrontOrdersHistoryStatisticsView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontOrdersHistoryStatisticsView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

StoreFrontOrdersHistoryStatisticsView.jinit_1 <- function(this, storeFrontOrdersHistoryStatisticsInterface) {
    JObject.jinit_0(this)
    StoreFrontOrdersHistoryStatisticsView.jfields(this)
        this$storeFrontOrdersHistoryStatisticsInterface <- storeFrontOrdersHistoryStatisticsInterface
    invisible(this)
}
StoreFrontOrdersHistoryStatisticsView.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFrontOrdersHistoryStatisticsView.jclass); StoreFrontOrdersHistoryStatisticsView.jinit_1(this, jp1); this }

StoreFrontOrdersHistoryStatisticsView.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this$storeFrontOrdersHistoryStatisticsInterface, "jm_toHashMap_0")
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(StoreFrontOrdersHistoryStatisticsData.jm_getInstance_0(), "NAME"), hashMap)
        return(node)
}
JR.defineMethod(StoreFrontOrdersHistoryStatisticsView.jclass, "jm_toXmlNode_1", StoreFrontOrdersHistoryStatisticsView.jvm_toXmlNode_1)



