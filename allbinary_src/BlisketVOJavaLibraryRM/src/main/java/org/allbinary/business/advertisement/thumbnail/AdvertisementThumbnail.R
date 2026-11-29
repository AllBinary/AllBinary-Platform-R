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
# package org.allbinary.business.advertisement.thumbnail

AdvertisementThumbnail.jclass <- JR.newClass("AdvertisementThumbnail", function() JObject.jclass, function() list(AdvertisementThumbnailInterface.jclass),
    list(imageFileName = NULL, imageUrl = NULL, constraint = NULL), FALSE)
AdvertisementThumbnail.jclinitDone <- FALSE
AdvertisementThumbnail.jclinit <- function() {
    if (!AdvertisementThumbnail.jclinitDone) {
        AdvertisementThumbnail.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvertisementThumbnail.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdvertisementThumbnail.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdvertisementThumbnail.jfields(this)
    invisible(this)
}
AdvertisementThumbnail.jnew_0 <- function() { this <- JR.newObject(AdvertisementThumbnail.jclass); AdvertisementThumbnail.jinit_0(this); this }

AdvertisementThumbnail.jvm_getFileName_0 <- function(this) {
        return(this$imageFileName)
}
JR.defineMethod(AdvertisementThumbnail.jclass, "jm_getFileName_0", AdvertisementThumbnail.jvm_getFileName_0)

AdvertisementThumbnail.jvm_getUrl_0 <- function(this) {
        return(this$imageUrl)
}
JR.defineMethod(AdvertisementThumbnail.jclass, "jm_getUrl_0", AdvertisementThumbnail.jvm_getUrl_0)

AdvertisementThumbnail.jvm_getTwoDimensionalConstraint_0 <- function(this) {
        return(this$constraint)
}
JR.defineMethod(AdvertisementThumbnail.jclass, "jm_getTwoDimensionalConstraint_0", AdvertisementThumbnail.jvm_getTwoDimensionalConstraint_0)



