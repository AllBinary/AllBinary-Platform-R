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
# package org.allbinary.business.user.modules.admin.store.order.ship

ShipOrderStoreAdminUserFactory.jclass <- JR.newClass("ShipOrderStoreAdminUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
ShipOrderStoreAdminUserFactory.jclinitDone <- FALSE
ShipOrderStoreAdminUserFactory.jclinit <- function() {
    if (!ShipOrderStoreAdminUserFactory.jclinitDone) {
        ShipOrderStoreAdminUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShipOrderStoreAdminUserFactory.jfields <- function(this) {
    invisible(NULL)
}

ShipOrderStoreAdminUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ShipOrderStoreAdminUserFactory.jfields(this)
    invisible(this)
}
ShipOrderStoreAdminUserFactory.jnew_0 <- function() { this <- JR.newObject(ShipOrderStoreAdminUserFactory.jclass); ShipOrderStoreAdminUserFactory.jinit_0(this); this }

ShipOrderStoreAdminUserFactory.jvm_getInstance_0 <- function(this) {
        return(ShipOrderStoreAdminUser.jnew_0())
}
JR.defineMethod(ShipOrderStoreAdminUserFactory.jclass, "jm_getInstance_0", ShipOrderStoreAdminUserFactory.jvm_getInstance_0)

ShipOrderStoreAdminUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(ShipOrderStoreAdminUser.jnew_1(hashMap))
}
JR.defineMethod(ShipOrderStoreAdminUserFactory.jclass, "jm_getInstance_1", ShipOrderStoreAdminUserFactory.jvm_getInstance_1)



