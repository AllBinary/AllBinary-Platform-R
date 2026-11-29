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

AdvertisementCampaigns.jclass <- JR.newClass("AdvertisementCampaigns", function() JObject.jclass, function() list(AdvertisementCampaignsInterface.jclass),
    list(advertisementsVector = NULL), FALSE)
AdvertisementCampaigns.jclinitDone <- FALSE
AdvertisementCampaigns.jclinit <- function() {
    if (!AdvertisementCampaigns.jclinitDone) {
        AdvertisementCampaigns.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvertisementCampaigns.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AdvertisementCampaigns.jinit_1 <- function(this, vector) {
    JObject.jinit_0(this)
    AdvertisementCampaigns.jfields(this)
        this$advertisementsVector <- this$advertisementsVector
    invisible(this)
}
AdvertisementCampaigns.jnew_1 <- function(jp1) { this <- JR.newObject(AdvertisementCampaigns.jclass); AdvertisementCampaigns.jinit_1(this, jp1); this }

AdvertisementCampaigns.jvm_add_1 <- function(this, advertisementInterface) {
        JR.send(this$advertisementsVector, "jm_add_1", advertisementInterface)
}
JR.defineMethod(AdvertisementCampaigns.jclass, "jm_add_1", AdvertisementCampaigns.jvm_add_1)

AdvertisementCampaigns.jvm_get_1 <- function(this, index) {
        return(JR.send(this$advertisementsVector, "jm_get_1", index))
}
JR.defineMethod(AdvertisementCampaigns.jclass, "jm_get_1", AdvertisementCampaigns.jvm_get_1)

AdvertisementCampaigns.jvm_size_0 <- function(this) {
        return(JR.send(this$advertisementsVector, "jm_size_0"))
}
JR.defineMethod(AdvertisementCampaigns.jclass, "jm_size_0", AdvertisementCampaigns.jvm_size_0)

AdvertisementCampaigns.jvm_isEnabled_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(AdvertisementCampaigns.jclass, "jm_isEnabled_0", AdvertisementCampaigns.jvm_isEnabled_0)

AdvertisementCampaigns.jvm_search_1 <- function(this, advertisementSearchInterface) {
        return(NULL)
}
JR.defineMethod(AdvertisementCampaigns.jclass, "jm_search_1", AdvertisementCampaigns.jvm_search_1)



