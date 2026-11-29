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
# package org.allbinary.business.user.modules.admin.store.customer

CustomerStoreAdminUserFactory.jclass <- JR.newClass("CustomerStoreAdminUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
CustomerStoreAdminUserFactory.jclinitDone <- FALSE
CustomerStoreAdminUserFactory.jclinit <- function() {
    if (!CustomerStoreAdminUserFactory.jclinitDone) {
        CustomerStoreAdminUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomerStoreAdminUserFactory.jfields <- function(this) {
    invisible(NULL)
}

CustomerStoreAdminUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomerStoreAdminUserFactory.jfields(this)
    invisible(this)
}
CustomerStoreAdminUserFactory.jnew_0 <- function() { this <- JR.newObject(CustomerStoreAdminUserFactory.jclass); CustomerStoreAdminUserFactory.jinit_0(this); this }

CustomerStoreAdminUserFactory.jvm_getInstance_0 <- function(this) {
        return(CustomerStoreAdminUser.jnew_0())
}
JR.defineMethod(CustomerStoreAdminUserFactory.jclass, "jm_getInstance_0", CustomerStoreAdminUserFactory.jvm_getInstance_0)

CustomerStoreAdminUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(CustomerStoreAdminUser.jnew_1(hashMap))
}
JR.defineMethod(CustomerStoreAdminUserFactory.jclass, "jm_getInstance_1", CustomerStoreAdminUserFactory.jvm_getInstance_1)



