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
# package org.allbinary.business.context.modules.storefront

StoreFrontsData.jclass <- JR.newClass("StoreFrontsData", function() JObject.jclass, function() list(),
    list(TYPE = NULL, RETAIL = NULL, SUBSCRIPTION = NULL, AUCTION = NULL, NEWS = NULL, BLOG = NULL, FORUM = NULL), FALSE)
StoreFrontsData.jcell_instance <- NULL
StoreFrontsData.jclinitDone <- FALSE
StoreFrontsData.jclinit <- function() {
    if (!StoreFrontsData.jclinitDone) {
        StoreFrontsData.jclinitDone <<- TRUE
        StoreFrontsData.jcell_instance <<- StoreFrontsData.jnew_0()
    }
    invisible(NULL)
}
StoreFrontsData.jstatic_instance <- function() { StoreFrontsData.jclinit(); StoreFrontsData.jcell_instance }
StoreFrontsData.jsetstatic_instance <- function(jvalue) { StoreFrontsData.jclinit(); StoreFrontsData.jcell_instance <<- jvalue; invisible(jvalue) }

StoreFrontsData.jfields <- function(this) {
    this$TYPE <- "STOREFRONTS_TYPE"
    this$RETAIL <- "STOREFRONTS_RETAIL"
    this$SUBSCRIPTION <- "STOREFRONTS_SUBSCRIPTION"
    this$AUCTION <- "STOREFRONTS_AUCTION"
    this$NEWS <- "STOREFRONTS_NEWS"
    this$BLOG <- "STOREFRONTS_BLOG"
    this$FORUM <- "STOREFRONTS_FORUM"
    invisible(NULL)
}
StoreFrontsData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontsData.jfields(this)
    invisible(this)
}
StoreFrontsData.jnew_0 <- function() { this <- JR.newObject(StoreFrontsData.jclass); StoreFrontsData.jinit_0(this); this }

StoreFrontsData.jm_getInstance_0 <- function() {
        return(StoreFrontsData.jstatic_instance())
}



