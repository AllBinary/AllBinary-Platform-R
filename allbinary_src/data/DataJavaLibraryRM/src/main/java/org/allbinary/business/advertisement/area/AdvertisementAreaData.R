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
# package org.allbinary.business.advertisement.area

AdvertisementAreaData.jclass <- JR.newClass("AdvertisementAreaData", function() JObject.jclass, function() list(),
    list(NAME = NULL, DESCRIPTION = NULL, CONSTRAINTS = NULL), FALSE)
AdvertisementAreaData.jcell_instance <- NULL
AdvertisementAreaData.jclinitDone <- FALSE
AdvertisementAreaData.jclinit <- function() {
    if (!AdvertisementAreaData.jclinitDone) {
        AdvertisementAreaData.jclinitDone <<- TRUE
        AdvertisementAreaData.jcell_instance <<- AdvertisementAreaData.jnew_0()
    }
    invisible(NULL)
}
AdvertisementAreaData.jstatic_instance <- function() { AdvertisementAreaData.jclinit(); AdvertisementAreaData.jcell_instance }
AdvertisementAreaData.jsetstatic_instance <- function(jvalue) { AdvertisementAreaData.jclinit(); AdvertisementAreaData.jcell_instance <<- jvalue; invisible(jvalue) }

AdvertisementAreaData.jfields <- function(this) {
    this$NAME <- "ADVERTISEMENT_NAME"
    this$DESCRIPTION <- "ADVERTISEMENT_DESCRIPTION"
    this$CONSTRAINTS <- "ADVERTISEMENT_CONSTRAINTS"
    invisible(NULL)
}

AdvertisementAreaData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdvertisementAreaData.jfields(this)
    invisible(this)
}
AdvertisementAreaData.jnew_0 <- function() { this <- JR.newObject(AdvertisementAreaData.jclass); AdvertisementAreaData.jinit_0(this); this }

AdvertisementAreaData.jm_getInstance_0 <- function() {
        return(AdvertisementAreaData.jstatic_instance())
}



