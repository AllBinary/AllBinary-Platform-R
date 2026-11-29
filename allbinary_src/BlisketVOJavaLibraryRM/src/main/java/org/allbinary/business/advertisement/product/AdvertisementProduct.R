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
# package org.allbinary.business.advertisement.product

AdvertisementProduct.jclass <- JR.newClass("AdvertisementProduct", function() JObject.jclass, function() list(AdvertisementProductInterface.jclass),
    list(type = NULL, link = NULL, number = 0, constraint = NULL), FALSE)
AdvertisementProduct.jclinitDone <- FALSE
AdvertisementProduct.jclinit <- function() {
    if (!AdvertisementProduct.jclinitDone) {
        AdvertisementProduct.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdvertisementProduct.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

AdvertisementProduct.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdvertisementProduct.jfields(this)
    invisible(this)
}
AdvertisementProduct.jnew_0 <- function() { this <- JR.newObject(AdvertisementProduct.jclass); AdvertisementProduct.jinit_0(this); this }

AdvertisementProduct.jvm_getType_0 <- function(this) {
        return(this$type)
}
JR.defineMethod(AdvertisementProduct.jclass, "jm_getType_0", AdvertisementProduct.jvm_getType_0)

AdvertisementProduct.jvm_getLink_0 <- function(this) {
        return(this$link)
}
JR.defineMethod(AdvertisementProduct.jclass, "jm_getLink_0", AdvertisementProduct.jvm_getLink_0)

AdvertisementProduct.jvm_getNumber_0 <- function(this) {
        return(this$number)
}
JR.defineMethod(AdvertisementProduct.jclass, "jm_getNumber_0", AdvertisementProduct.jvm_getNumber_0)

AdvertisementProduct.jvm_getTwoDimensionalConstraint_0 <- function(this) {
        return(this$constraint)
}
JR.defineMethod(AdvertisementProduct.jclass, "jm_getTwoDimensionalConstraint_0", AdvertisementProduct.jvm_getTwoDimensionalConstraint_0)



