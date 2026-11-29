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
# package org.allbinary.business.user.modules.admin.store.product

ProductStoreAdminUserFactory.jclass <- JR.newClass("ProductStoreAdminUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
ProductStoreAdminUserFactory.jclinitDone <- FALSE
ProductStoreAdminUserFactory.jclinit <- function() {
    if (!ProductStoreAdminUserFactory.jclinitDone) {
        ProductStoreAdminUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ProductStoreAdminUserFactory.jfields <- function(this) {
    invisible(NULL)
}

ProductStoreAdminUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ProductStoreAdminUserFactory.jfields(this)
    invisible(this)
}
ProductStoreAdminUserFactory.jnew_0 <- function() { this <- JR.newObject(ProductStoreAdminUserFactory.jclass); ProductStoreAdminUserFactory.jinit_0(this); this }

ProductStoreAdminUserFactory.jvm_getInstance_0 <- function(this) {
        return(ProductStoreAdminUser.jnew_0())
}
JR.defineMethod(ProductStoreAdminUserFactory.jclass, "jm_getInstance_0", ProductStoreAdminUserFactory.jvm_getInstance_0)

ProductStoreAdminUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(ProductStoreAdminUser.jnew_1(hashMap))
}
JR.defineMethod(ProductStoreAdminUserFactory.jclass, "jm_getInstance_1", ProductStoreAdminUserFactory.jvm_getInstance_1)



