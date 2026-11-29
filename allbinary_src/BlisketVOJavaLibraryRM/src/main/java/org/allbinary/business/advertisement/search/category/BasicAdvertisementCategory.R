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
# package org.allbinary.business.advertisement.search.category

BasicAdvertisementCategory.jclass <- JR.newClass("BasicAdvertisementCategory", function() JObject.jclass, function() list(AdvertisementCategoryInterface.jclass),
    list(categoryId = NULL), FALSE)
BasicAdvertisementCategory.jclinitDone <- FALSE
BasicAdvertisementCategory.jclinit <- function() {
    if (!BasicAdvertisementCategory.jclinitDone) {
        BasicAdvertisementCategory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

BasicAdvertisementCategory.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

BasicAdvertisementCategory.jinit_1 <- function(this, categoryId) {
    JObject.jinit_0(this)
    BasicAdvertisementCategory.jfields(this)
        this$categoryId <- categoryId
    invisible(this)
}
BasicAdvertisementCategory.jnew_1 <- function(jp1) { this <- JR.newObject(BasicAdvertisementCategory.jclass); BasicAdvertisementCategory.jinit_1(this, jp1); this }

BasicAdvertisementCategory.jvm_toString_0 <- function(this) {
        return(this$categoryId)
}
JR.defineMethod(BasicAdvertisementCategory.jclass, "jm_toString_0", BasicAdvertisementCategory.jvm_toString_0)



