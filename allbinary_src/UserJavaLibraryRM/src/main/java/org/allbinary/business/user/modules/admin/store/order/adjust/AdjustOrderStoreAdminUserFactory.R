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
# package org.allbinary.business.user.modules.admin.store.order.adjust

AdjustOrderStoreAdminUserFactory.jclass <- JR.newClass("AdjustOrderStoreAdminUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
AdjustOrderStoreAdminUserFactory.jclinitDone <- FALSE
AdjustOrderStoreAdminUserFactory.jclinit <- function() {
    if (!AdjustOrderStoreAdminUserFactory.jclinitDone) {
        AdjustOrderStoreAdminUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdjustOrderStoreAdminUserFactory.jfields <- function(this) {
    invisible(NULL)
}

AdjustOrderStoreAdminUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AdjustOrderStoreAdminUserFactory.jfields(this)
    invisible(this)
}
AdjustOrderStoreAdminUserFactory.jnew_0 <- function() { this <- JR.newObject(AdjustOrderStoreAdminUserFactory.jclass); AdjustOrderStoreAdminUserFactory.jinit_0(this); this }

AdjustOrderStoreAdminUserFactory.jvm_getInstance_0 <- function(this) {
        return(AdjustOrderStoreAdminUser.jnew_0())
}
JR.defineMethod(AdjustOrderStoreAdminUserFactory.jclass, "jm_getInstance_0", AdjustOrderStoreAdminUserFactory.jvm_getInstance_0)

AdjustOrderStoreAdminUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(AdjustOrderStoreAdminUser.jnew_1(hashMap))
}
JR.defineMethod(AdjustOrderStoreAdminUserFactory.jclass, "jm_getInstance_1", AdjustOrderStoreAdminUserFactory.jvm_getInstance_1)



