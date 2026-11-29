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

AdvertisementArea.jclass <- JR.newClass("AdvertisementArea", function() JObject.jclass, function() list(AdvertisementAreaInterface.jclass),
    list(name = NULL, storeName = NULL, description = NULL, advertisementAreaConstraintsInterface = NULL, campaign = NULL), FALSE)
AdvertisementArea.jclinitDone <- FALSE
AdvertisementArea.jclinit <- function() {
    if (!AdvertisementArea.jclinitDone) {
        AdvertisementArea.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvertisementArea.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdvertisementArea.jinit_1 <- function(this, hashMap) {
    JObject.jinit_0(this)
    AdvertisementArea.jfields(this)
        this$name <- JR.send(hashMap, "jm_get_1", JR.get(AdvertisementAreaData.jm_getInstance_0(), "NAME"))
        this$storeName <- JR.send(hashMap, "jm_get_1", JR.get(StoreFrontData.jm_getInstance_0(), "NAME"))
        this$description <- JR.send(hashMap, "jm_get_1", JR.get(AdvertisementAreaData.jm_getInstance_0(), "DESCRIPTION"))
        constraintsDomString <- JR.send(hashMap, "jm_get_1", JR.get(AdvertisementAreaData.jm_getInstance_0(), "CONSTRAINTS"))
        document <- DomDocumentHelper.jm_create_1(constraintsDomString)
        this$advertisementAreaConstraintsInterface <- AdvertisementAreaConstraints.jnew_1(document)
        this$campaign <- JR.send(hashMap, "jm_get_1", JR.get(AdvertisementCampaignData.jm_getInstance_0(), "NAME"))
    invisible(this)
}
AdvertisementArea.jnew_1 <- function(jp1) { this <- JR.newObject(AdvertisementArea.jclass); AdvertisementArea.jinit_1(this, jp1); this }

AdvertisementArea.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(AdvertisementArea.jclass, "jm_getName_0", AdvertisementArea.jvm_getName_0)

AdvertisementArea.jvm_getStoreName_0 <- function(this) {
        return(this$storeName)
}
JR.defineMethod(AdvertisementArea.jclass, "jm_getStoreName_0", AdvertisementArea.jvm_getStoreName_0)

AdvertisementArea.jvm_getDescription_0 <- function(this) {
        return(this$description)
}
JR.defineMethod(AdvertisementArea.jclass, "jm_getDescription_0", AdvertisementArea.jvm_getDescription_0)

AdvertisementArea.jvm_getConstraints_0 <- function(this) {
        return(this$advertisementAreaConstraintsInterface)
}
JR.defineMethod(AdvertisementArea.jclass, "jm_getConstraints_0", AdvertisementArea.jvm_getConstraints_0)

AdvertisementArea.jvm_getCampaign_0 <- function(this) {
        return(this$campaign)
}
JR.defineMethod(AdvertisementArea.jclass, "jm_getCampaign_0", AdvertisementArea.jvm_getCampaign_0)

AdvertisementArea.jvm_setName_1 <- function(this, name) {
        this$name <- name
}
JR.defineMethod(AdvertisementArea.jclass, "jm_setName_1", AdvertisementArea.jvm_setName_1)

AdvertisementArea.jvm_setStoreName_1 <- function(this, storeName) {
        this$storeName <- storeName
}
JR.defineMethod(AdvertisementArea.jclass, "jm_setStoreName_1", AdvertisementArea.jvm_setStoreName_1)

AdvertisementArea.jvm_setDescription_1 <- function(this, description) {
        this$description <- description
}
JR.defineMethod(AdvertisementArea.jclass, "jm_setDescription_1", AdvertisementArea.jvm_setDescription_1)

AdvertisementArea.jvm_setConstraints_1 <- function(this, advertisementConstraintsInterface) {
        this$advertisementAreaConstraintsInterface <- this$advertisementAreaConstraintsInterface
}
JR.defineMethod(AdvertisementArea.jclass, "jm_setConstraints_1", AdvertisementArea.jvm_setConstraints_1)

AdvertisementArea.jvm_setCampaign_1 <- function(this, campaign) {
        this$campaign <- campaign
}
JR.defineMethod(AdvertisementArea.jclass, "jm_setCampaign_1", AdvertisementArea.jvm_setCampaign_1)



