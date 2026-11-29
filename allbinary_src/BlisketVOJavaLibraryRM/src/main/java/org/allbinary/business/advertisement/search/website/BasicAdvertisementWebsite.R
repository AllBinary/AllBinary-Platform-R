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
# package org.allbinary.business.advertisement.search.website

BasicAdvertisementWebsite.jclass <- JR.newClass("BasicAdvertisementWebsite", function() JObject.jclass, function() list(AdvertisementWebsiteInterface.jclass),
    list(websiteId = NULL), FALSE)
BasicAdvertisementWebsite.jclinitDone <- FALSE
BasicAdvertisementWebsite.jclinit <- function() {
    if (!BasicAdvertisementWebsite.jclinitDone) {
        BasicAdvertisementWebsite.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicAdvertisementWebsite.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

BasicAdvertisementWebsite.jinit_1 <- function(this, websiteId) {
    JObject.jinit_0(this)
    BasicAdvertisementWebsite.jfields(this)
        this$websiteId <- websiteId
    invisible(this)
}
BasicAdvertisementWebsite.jnew_1 <- function(jp1) { this <- JR.newObject(BasicAdvertisementWebsite.jclass); BasicAdvertisementWebsite.jinit_1(this, jp1); this }

BasicAdvertisementWebsite.jvm_toString_0 <- function(this) {
        return(this$websiteId)
}
JR.defineMethod(BasicAdvertisementWebsite.jclass, "jm_toString_0", BasicAdvertisementWebsite.jvm_toString_0)



