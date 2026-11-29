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
# package org.allbinary.business.context.modules.storefront.statistics.users

StoreFrontUsersStatisticsData.jclass <- JR.newClass("StoreFrontUsersStatisticsData", function() JObject.jclass, function() list(),
    list(NAME = NULL, NUMBEROFUSERS = NULL), FALSE)
StoreFrontUsersStatisticsData.jcell_instance <- NULL
StoreFrontUsersStatisticsData.jclinitDone <- FALSE
StoreFrontUsersStatisticsData.jclinit <- function() {
    if (!StoreFrontUsersStatisticsData.jclinitDone) {
        StoreFrontUsersStatisticsData.jclinitDone <<- TRUE
        StoreFrontUsersStatisticsData.jcell_instance <<- StoreFrontUsersStatisticsData.jnew_0()
    }
    invisible(NULL)
}
StoreFrontUsersStatisticsData.jstatic_instance <- function() { StoreFrontUsersStatisticsData.jclinit(); StoreFrontUsersStatisticsData.jcell_instance }
StoreFrontUsersStatisticsData.jsetstatic_instance <- function(jvalue) { StoreFrontUsersStatisticsData.jclinit(); StoreFrontUsersStatisticsData.jcell_instance <<- jvalue; invisible(jvalue) }

StoreFrontUsersStatisticsData.jfields <- function(this) {
    this$NAME <- "STOREFRONT_USERS_STATISTICS_NAME"
    this$NUMBEROFUSERS <- "STOREFRONT_USERS_STATISTICS_NUMBER_OF_USERS"
    invisible(NULL)
}

StoreFrontUsersStatisticsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontUsersStatisticsData.jfields(this)
    invisible(this)
}
StoreFrontUsersStatisticsData.jnew_0 <- function() { this <- JR.newObject(StoreFrontUsersStatisticsData.jclass); StoreFrontUsersStatisticsData.jinit_0(this); this }

StoreFrontUsersStatisticsData.jm_getInstance_0 <- function() {
        return(StoreFrontUsersStatisticsData.jstatic_instance())
}



