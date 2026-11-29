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
# package org.allbinary.business.context.modules.storefront.statistics.advertisements

StoreFrontAdvertisementsStatisticsView.jclass <- JR.newClass("StoreFrontAdvertisementsStatisticsView", function() JObject.jclass, function() list(DomNodeInterface.jclass),
    list(storeFrontAdvertisementsStatisticsInterface = NULL), FALSE)
StoreFrontAdvertisementsStatisticsView.jclinitDone <- FALSE
StoreFrontAdvertisementsStatisticsView.jclinit <- function() {
    if (!StoreFrontAdvertisementsStatisticsView.jclinitDone) {
        StoreFrontAdvertisementsStatisticsView.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontAdvertisementsStatisticsView.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

StoreFrontAdvertisementsStatisticsView.jinit_1 <- function(this, storeFrontAdvertisementsStatisticsInterface) {
    JObject.jinit_0(this)
    StoreFrontAdvertisementsStatisticsView.jfields(this)
        this$storeFrontAdvertisementsStatisticsInterface <- storeFrontAdvertisementsStatisticsInterface
    invisible(this)
}
StoreFrontAdvertisementsStatisticsView.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFrontAdvertisementsStatisticsView.jclass); StoreFrontAdvertisementsStatisticsView.jinit_1(this, jp1); this }

StoreFrontAdvertisementsStatisticsView.jvm_toXmlNode_1 <- function(this, document) {
        hashMap <- JR.send(this$storeFrontAdvertisementsStatisticsInterface, "jm_toHashMap_0")
        node <- ModDomHelper.jm_createNameValueNodes_3(document, JR.get(StoreFrontAdvertisementsStatisticsData.jm_getInstance_0(), "NAME"), hashMap)
        return(node)
}
JR.defineMethod(StoreFrontAdvertisementsStatisticsView.jclass, "jm_toXmlNode_1", StoreFrontAdvertisementsStatisticsView.jvm_toXmlNode_1)



