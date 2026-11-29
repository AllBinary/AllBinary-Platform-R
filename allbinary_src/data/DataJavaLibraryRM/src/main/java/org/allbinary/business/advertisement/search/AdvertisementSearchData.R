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
# package org.allbinary.business.advertisement.search

AdvertisementSearchData.jclass <- JR.newClass("AdvertisementSearchData", function() JObject.jclass, function() list(),
    list(TITLE = NULL, PRICE = NULL, RELEVANCY = NULL, POPULARITY = NULL), FALSE)
AdvertisementSearchData.jcell_instance <- NULL
AdvertisementSearchData.jclinitDone <- FALSE
AdvertisementSearchData.jclinit <- function() {
    if (!AdvertisementSearchData.jclinitDone) {
        AdvertisementSearchData.jclinitDone <<- TRUE
        AdvertisementSearchData.jcell_instance <<- AdvertisementSearchData.jnew_0()
    }
    invisible(NULL)
}
AdvertisementSearchData.jstatic_instance <- function() { AdvertisementSearchData.jclinit(); AdvertisementSearchData.jcell_instance }
AdvertisementSearchData.jsetstatic_instance <- function(jvalue) { AdvertisementSearchData.jclinit(); AdvertisementSearchData.jcell_instance <<- jvalue; invisible(jvalue) }

AdvertisementSearchData.jfields <- function(this) {
    this$TITLE <- "AFFILIATE_TITLE"
    this$PRICE <- "AFFILIATE_PRICE"
    this$RELEVANCY <- "AFFILIATE_RELEVANCY"
    this$POPULARITY <- "AFFILIATE_POPULARITY"
    invisible(NULL)
}

AdvertisementSearchData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdvertisementSearchData.jfields(this)
    invisible(this)
}
AdvertisementSearchData.jnew_0 <- function() { this <- JR.newObject(AdvertisementSearchData.jclass); AdvertisementSearchData.jinit_0(this); this }

AdvertisementSearchData.jm_getInstance_0 <- function() {
        return(AdvertisementSearchData.jstatic_instance())
}



