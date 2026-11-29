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

StoreFrontStatisticsData.jclass <- JR.newClass("StoreFrontStatisticsData", function() JObject.jclass, function() list(),
    list(NAME = NULL), FALSE)
StoreFrontStatisticsData.jcell_instance <- NULL
StoreFrontStatisticsData.jclinitDone <- FALSE
StoreFrontStatisticsData.jclinit <- function() {
    if (!StoreFrontStatisticsData.jclinitDone) {
        StoreFrontStatisticsData.jclinitDone <<- TRUE
        StoreFrontStatisticsData.jcell_instance <<- StoreFrontStatisticsData.jnew_0()
    }
    invisible(NULL)
}
StoreFrontStatisticsData.jstatic_instance <- function() { StoreFrontStatisticsData.jclinit(); StoreFrontStatisticsData.jcell_instance }
StoreFrontStatisticsData.jsetstatic_instance <- function(jvalue) { StoreFrontStatisticsData.jclinit(); StoreFrontStatisticsData.jcell_instance <<- jvalue; invisible(jvalue) }

StoreFrontStatisticsData.jfields <- function(this) {
    this$NAME <- "STOREFRONT_STATISTICS_NAME"
    invisible(NULL)
}

StoreFrontStatisticsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontStatisticsData.jfields(this)
    invisible(this)
}
StoreFrontStatisticsData.jnew_0 <- function() { this <- JR.newObject(StoreFrontStatisticsData.jclass); StoreFrontStatisticsData.jinit_0(this); this }

StoreFrontStatisticsData.jm_getInstance_0 <- function() {
        return(StoreFrontStatisticsData.jstatic_instance())
}



