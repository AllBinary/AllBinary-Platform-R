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

StoreFrontInventoryStatisticsView.jclass <- JR.newClass("StoreFrontInventoryStatisticsView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(storeFrontInventoryStatisticsInterface = NULL), FALSE)
StoreFrontInventoryStatisticsView.jclinitDone <- FALSE
StoreFrontInventoryStatisticsView.jclinit <- function() {
    if (!StoreFrontInventoryStatisticsView.jclinitDone) {
        StoreFrontInventoryStatisticsView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontInventoryStatisticsView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

StoreFrontInventoryStatisticsView.jinit_1 <- function(this, storeFrontInventoryStatisticsInterface) {
    JObject.jinit_0(this)
    StoreFrontInventoryStatisticsView.jfields(this)
        this$storeFrontInventoryStatisticsInterface <- storeFrontInventoryStatisticsInterface
    invisible(this)
}
StoreFrontInventoryStatisticsView.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFrontInventoryStatisticsView.jclass); StoreFrontInventoryStatisticsView.jinit_1(this, jp1); this }

StoreFrontInventoryStatisticsView.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this$storeFrontInventoryStatisticsInterface, "jm_toHashMap_0")
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(StoreFrontInventoryStatisticsData.jm_getInstance_0(), "NAME"), hashMap)
        return(node)
}
JR.defineMethod(StoreFrontInventoryStatisticsView.jclass, "jm_toXmlNode_1", StoreFrontInventoryStatisticsView.jvm_toXmlNode_1)



