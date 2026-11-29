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
# package org.allbinary.business.advertisement.campaign

AdvertisementCampaignData.jclass <- JR.newClass("AdvertisementCampaignData", function() JObject.jclass, function() list(),
    list(NAME = NULL, DESCRIPTION = NULL, CONFIG = NULL), FALSE)
AdvertisementCampaignData.jcell_instance <- NULL
AdvertisementCampaignData.jclinitDone <- FALSE
AdvertisementCampaignData.jclinit <- function() {
    if (!AdvertisementCampaignData.jclinitDone) {
        AdvertisementCampaignData.jclinitDone <<- TRUE
        AdvertisementCampaignData.jcell_instance <<- AdvertisementCampaignData.jnew_0()
    }
    invisible(NULL)
}
AdvertisementCampaignData.jstatic_instance <- function() { AdvertisementCampaignData.jclinit(); AdvertisementCampaignData.jcell_instance }
AdvertisementCampaignData.jsetstatic_instance <- function(jvalue) { AdvertisementCampaignData.jclinit(); AdvertisementCampaignData.jcell_instance <<- jvalue; invisible(jvalue) }

AdvertisementCampaignData.jfields <- function(this) {
    this$NAME <- "ADVERTISEMENTCAMPAIGN_NAME"
    this$DESCRIPTION <- "ADVERTISEMENTCAMPAIGN_DESCRIPTION"
    this$CONFIG <- "ADVERTISEMENTCAMPAIGN_CONFIG"
    invisible(NULL)
}

AdvertisementCampaignData.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdvertisementCampaignData.jfields(this)
    invisible(this)
}
AdvertisementCampaignData.jnew_0 <- function() { this <- JR.newObject(AdvertisementCampaignData.jclass); AdvertisementCampaignData.jinit_0(this); this }

AdvertisementCampaignData.jm_getInstance_0 <- function() {
        return(AdvertisementCampaignData.jstatic_instance())
}



