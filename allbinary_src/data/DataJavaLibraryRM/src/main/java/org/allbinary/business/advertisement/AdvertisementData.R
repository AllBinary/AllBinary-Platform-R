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
# package org.allbinary.business.advertisement

AdvertisementData.jclass <- JR.newClass("AdvertisementData", function() JObject.jclass, function() list(),
    list(NAME = NULL, DESCRIPTION = NULL), FALSE)
AdvertisementData.jcell_instance <- NULL
AdvertisementData.jclinitDone <- FALSE
AdvertisementData.jclinit <- function() {
    if (!AdvertisementData.jclinitDone) {
        AdvertisementData.jclinitDone <<- TRUE
        AdvertisementData.jcell_instance <<- AdvertisementData.jnew_0()
    }
    invisible(NULL)
}
AdvertisementData.jstatic_instance <- function() { AdvertisementData.jclinit(); AdvertisementData.jcell_instance }
AdvertisementData.jsetstatic_instance <- function(jvalue) { AdvertisementData.jclinit(); AdvertisementData.jcell_instance <<- jvalue; invisible(jvalue) }

AdvertisementData.jfields <- function(this) {
    this$NAME <- "ADVERTISEMENT_NAME"
    this$DESCRIPTION <- "ADVERTISEMENT_DESCRIPTION"
    invisible(NULL)
}

AdvertisementData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdvertisementData.jfields(this)
    invisible(this)
}
AdvertisementData.jnew_0 <- function() { this <- JR.newObject(AdvertisementData.jclass); AdvertisementData.jinit_0(this); this }

AdvertisementData.jm_getInstance_0 <- function() {
        return(AdvertisementData.jstatic_instance())
}



