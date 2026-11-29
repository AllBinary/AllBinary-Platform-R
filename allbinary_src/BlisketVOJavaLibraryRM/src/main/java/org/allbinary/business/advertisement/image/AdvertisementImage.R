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
# package org.allbinary.business.advertisement.image

AdvertisementImage.jclass <- JR.newClass("AdvertisementImage", function() JObject.jclass, function() list(AdvertisementImageInterface.jclass),
    list(imageFileName = NULL, imageUrl = NULL, constraint = NULL), FALSE)
AdvertisementImage.jclinitDone <- FALSE
AdvertisementImage.jclinit <- function() {
    if (!AdvertisementImage.jclinitDone) {
        AdvertisementImage.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvertisementImage.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdvertisementImage.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdvertisementImage.jfields(this)
    invisible(this)
}
AdvertisementImage.jnew_0 <- function() { this <- JR.newObject(AdvertisementImage.jclass); AdvertisementImage.jinit_0(this); this }

AdvertisementImage.jvm_getFileName_0 <- function(this) {
        return(this$imageFileName)
}
JR.defineMethod(AdvertisementImage.jclass, "jm_getFileName_0", AdvertisementImage.jvm_getFileName_0)

AdvertisementImage.jvm_getUrl_0 <- function(this) {
        return(this$imageUrl)
}
JR.defineMethod(AdvertisementImage.jclass, "jm_getUrl_0", AdvertisementImage.jvm_getUrl_0)

AdvertisementImage.jvm_getTwoDimensionalConstraint_0 <- function(this) {
        return(this$constraint)
}
JR.defineMethod(AdvertisementImage.jclass, "jm_getTwoDimensionalConstraint_0", AdvertisementImage.jvm_getTwoDimensionalConstraint_0)



