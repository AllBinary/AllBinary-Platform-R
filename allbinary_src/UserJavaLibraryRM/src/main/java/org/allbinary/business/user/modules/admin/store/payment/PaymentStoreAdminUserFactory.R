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
# package org.allbinary.business.user.modules.admin.store.payment

PaymentStoreAdminUserFactory.jclass <- JR.newClass("PaymentStoreAdminUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
PaymentStoreAdminUserFactory.jclinitDone <- FALSE
PaymentStoreAdminUserFactory.jclinit <- function() {
    if (!PaymentStoreAdminUserFactory.jclinitDone) {
        PaymentStoreAdminUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentStoreAdminUserFactory.jfields <- function(this) {
    invisible(NULL)
}

PaymentStoreAdminUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PaymentStoreAdminUserFactory.jfields(this)
    invisible(this)
}
PaymentStoreAdminUserFactory.jnew_0 <- function() { this <- JR.newObject(PaymentStoreAdminUserFactory.jclass); PaymentStoreAdminUserFactory.jinit_0(this); this }

PaymentStoreAdminUserFactory.jvm_getInstance_0 <- function(this) {
        return(PaymentStoreAdminUser.jnew_0())
}
JR.defineMethod(PaymentStoreAdminUserFactory.jclass, "jm_getInstance_0", PaymentStoreAdminUserFactory.jvm_getInstance_0)

PaymentStoreAdminUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(PaymentStoreAdminUser.jnew_1(hashMap))
}
JR.defineMethod(PaymentStoreAdminUserFactory.jclass, "jm_getInstance_1", PaymentStoreAdminUserFactory.jvm_getInstance_1)



