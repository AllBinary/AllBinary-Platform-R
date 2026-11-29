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

AdvertisementCampaign.jclass <- JR.newClass("AdvertisementCampaign", function() JObject.jclass, function() list(AdvertisementCampaignInterface.jclass),
    list(hashMap = NULL), FALSE)
AdvertisementCampaign.jclinitDone <- FALSE
AdvertisementCampaign.jclinit <- function() {
    if (!AdvertisementCampaign.jclinitDone) {
        AdvertisementCampaign.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvertisementCampaign.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AdvertisementCampaign.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    AdvertisementCampaign.jfields(this)
        this$hashMap <- hashMap
    invisible(this)
}
AdvertisementCampaign.jnew_1 <- function(jp1) { this <- JR.newObject(AdvertisementCampaign.jclass); AdvertisementCampaign.jinit_1(this, jp1); this }

AdvertisementCampaign.jvm_getComponent_0 <- function(this) {
        return(NULL)
}
JR.defineMethod(AdvertisementCampaign.jclass, "jm_getComponent_0", AdvertisementCampaign.jvm_getComponent_0)

AdvertisementCampaign.jvm_getName_0 <- function(this) {
        return(JR.send(this$hashMap, "jm_get_1", JR.get(AdvertisementCampaignData.jm_getInstance_0(), "NAME")))
}
JR.defineMethod(AdvertisementCampaign.jclass, "jm_getName_0", AdvertisementCampaign.jvm_getName_0)

AdvertisementCampaign.jvm_setComponentName_1 <- function(this, name) {
        JR.send(this$hashMap, "jm_put_2", DynamicObjectData.jstatic_NAME(), name)
}
JR.defineMethod(AdvertisementCampaign.jclass, "jm_setComponentName_1", AdvertisementCampaign.jvm_setComponentName_1)

AdvertisementCampaign.jvm_setName_1 <- function(this, name) {
        JR.send(this$hashMap, "jm_put_2", JR.get(AdvertisementCampaignData.jm_getInstance_0(), "NAME"), name)
}
JR.defineMethod(AdvertisementCampaign.jclass, "jm_setName_1", AdvertisementCampaign.jvm_setName_1)

AdvertisementCampaign.jvm_search_1 <- function(this, advertisementSearchInterface) {
        return(NULL)
}
JR.defineMethod(AdvertisementCampaign.jclass, "jm_search_1", AdvertisementCampaign.jvm_search_1)



