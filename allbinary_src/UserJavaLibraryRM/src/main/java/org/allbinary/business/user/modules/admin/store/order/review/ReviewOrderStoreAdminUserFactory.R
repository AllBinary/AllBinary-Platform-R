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
# package org.allbinary.business.user.modules.admin.store.order.review

ReviewOrderStoreAdminUserFactory.jclass <- JR.newClass("ReviewOrderStoreAdminUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
ReviewOrderStoreAdminUserFactory.jclinitDone <- FALSE
ReviewOrderStoreAdminUserFactory.jclinit <- function() {
    if (!ReviewOrderStoreAdminUserFactory.jclinitDone) {
        ReviewOrderStoreAdminUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ReviewOrderStoreAdminUserFactory.jfields <- function(this) {
    invisible(NULL)
}

ReviewOrderStoreAdminUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ReviewOrderStoreAdminUserFactory.jfields(this)
    invisible(this)
}
ReviewOrderStoreAdminUserFactory.jnew_0 <- function() { this <- JR.newObject(ReviewOrderStoreAdminUserFactory.jclass); ReviewOrderStoreAdminUserFactory.jinit_0(this); this }

ReviewOrderStoreAdminUserFactory.jvm_getInstance_0 <- function(this) {
        return(ReviewOrderStoreAdminUser.jnew_0())
}
JR.defineMethod(ReviewOrderStoreAdminUserFactory.jclass, "jm_getInstance_0", ReviewOrderStoreAdminUserFactory.jvm_getInstance_0)

ReviewOrderStoreAdminUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(ReviewOrderStoreAdminUser.jnew_1(hashMap))
}
JR.defineMethod(ReviewOrderStoreAdminUserFactory.jclass, "jm_getInstance_1", ReviewOrderStoreAdminUserFactory.jvm_getInstance_1)



