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

StoreFrontAdvertisementsStatisticsData.jclass <- JR.newClass("StoreFrontAdvertisementsStatisticsData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
StoreFrontAdvertisementsStatisticsData.jcell_instance <- NULL
StoreFrontAdvertisementsStatisticsData.jclinitDone <- FALSE
StoreFrontAdvertisementsStatisticsData.jclinit <- function() {
    if (!StoreFrontAdvertisementsStatisticsData.jclinitDone) {
        StoreFrontAdvertisementsStatisticsData.jclinitDone <<- TRUE
        StoreFrontAdvertisementsStatisticsData.jcell_instance <<- StoreFrontAdvertisementsStatisticsData.jnew_0()
    }
    invisible(NULL)
}
StoreFrontAdvertisementsStatisticsData.jstatic_instance <- function() { StoreFrontAdvertisementsStatisticsData.jclinit(); StoreFrontAdvertisementsStatisticsData.jcell_instance }
StoreFrontAdvertisementsStatisticsData.jsetstatic_instance <- function(jvalue) { StoreFrontAdvertisementsStatisticsData.jclinit(); StoreFrontAdvertisementsStatisticsData.jcell_instance <<- jvalue; invisible(jvalue) }

StoreFrontAdvertisementsStatisticsData.jfields <- function(this) {
    this$NAME <- "STOREFRONT_ADVERTISEMENTS_STATISTICS_NAME"
    invisible(NULL)
}

StoreFrontAdvertisementsStatisticsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontAdvertisementsStatisticsData.jfields(this)
    invisible(this)
}
StoreFrontAdvertisementsStatisticsData.jnew_0 <- function() { this <- JR.newObject(StoreFrontAdvertisementsStatisticsData.jclass); StoreFrontAdvertisementsStatisticsData.jinit_0(this); this }

StoreFrontAdvertisementsStatisticsData.jm_getInstance_0 <- function() {
        return(StoreFrontAdvertisementsStatisticsData.jstatic_instance())
}



