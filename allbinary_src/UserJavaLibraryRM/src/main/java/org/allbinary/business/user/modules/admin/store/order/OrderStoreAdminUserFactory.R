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
# package org.allbinary.business.user.modules.admin.store.order

OrderStoreAdminUserFactory.jclass <- JR.newClass("OrderStoreAdminUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
OrderStoreAdminUserFactory.jclinitDone <- FALSE
OrderStoreAdminUserFactory.jclinit <- function() {
    if (!OrderStoreAdminUserFactory.jclinitDone) {
        OrderStoreAdminUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderStoreAdminUserFactory.jfields <- function(this) {
    invisible(NULL)
}

OrderStoreAdminUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    OrderStoreAdminUserFactory.jfields(this)
    invisible(this)
}
OrderStoreAdminUserFactory.jnew_0 <- function() { this <- JR.newObject(OrderStoreAdminUserFactory.jclass); OrderStoreAdminUserFactory.jinit_0(this); this }

OrderStoreAdminUserFactory.jvm_getInstance_0 <- function(this) {
        return(OrderStoreAdminUser.jnew_0())
}
JR.defineMethod(OrderStoreAdminUserFactory.jclass, "jm_getInstance_0", OrderStoreAdminUserFactory.jvm_getInstance_0)

OrderStoreAdminUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(OrderStoreAdminUser.jnew_1(hashMap))
}
JR.defineMethod(OrderStoreAdminUserFactory.jclass, "jm_getInstance_1", OrderStoreAdminUserFactory.jvm_getInstance_1)



