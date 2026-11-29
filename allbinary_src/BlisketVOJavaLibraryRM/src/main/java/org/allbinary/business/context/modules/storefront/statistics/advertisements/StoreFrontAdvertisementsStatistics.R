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

StoreFrontAdvertisementsStatistics.jclass <- JR.newClass("StoreFrontAdvertisementsStatistics", function() JObject.jclass, function() list(StoreFrontAdvertisementsStatisticsInterface.jclass),
    list(), FALSE)
StoreFrontAdvertisementsStatistics.jclinitDone <- FALSE
StoreFrontAdvertisementsStatistics.jclinit <- function() {
    if (!StoreFrontAdvertisementsStatistics.jclinitDone) {
        StoreFrontAdvertisementsStatistics.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreFrontAdvertisementsStatistics.jfields <- function(this) {
    invisible(NULL)
}

StoreFrontAdvertisementsStatistics.jinit_1 <- function(this, storeFrontInterface) {
    JObject.jinit_0(this)
    StoreFrontAdvertisementsStatistics.jfields(this)
    invisible(this)
}
StoreFrontAdvertisementsStatistics.jnew_1 <- function(jp1) { this <- JR.newObject(StoreFrontAdvertisementsStatistics.jclass); StoreFrontAdvertisementsStatistics.jinit_1(this, jp1); this }

StoreFrontAdvertisementsStatistics.jvm_toHashMap_0 <- function(this) {
        hashMap <- JR.send(StdUtil.jm_getInstance_0(), "jm_createHashMap_0")
        return(hashMap)
}
JR.defineMethod(StoreFrontAdvertisementsStatistics.jclass, "jm_toHashMap_0", StoreFrontAdvertisementsStatistics.jvm_toHashMap_0)

StoreFrontAdvertisementsStatistics.jvm_toVector_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(StoreFrontAdvertisementsStatistics.jclass, "jm_toVector_0", StoreFrontAdvertisementsStatistics.jvm_toVector_0)

StoreFrontAdvertisementsStatistics.jvm_getKey_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(StoreFrontAdvertisementsStatistics.jclass, "jm_getKey_0", StoreFrontAdvertisementsStatistics.jvm_getKey_0)



