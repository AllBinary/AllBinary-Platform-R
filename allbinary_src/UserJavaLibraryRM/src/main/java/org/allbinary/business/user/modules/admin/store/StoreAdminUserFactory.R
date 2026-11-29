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
# package org.allbinary.business.user.modules.admin.store

StoreAdminUserFactory.jclass <- JR.newClass("StoreAdminUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
StoreAdminUserFactory.jclinitDone <- FALSE
StoreAdminUserFactory.jclinit <- function() {
    if (!StoreAdminUserFactory.jclinitDone) {
        StoreAdminUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreAdminUserFactory.jfields <- function(this) {
    invisible(NULL)
}

StoreAdminUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreAdminUserFactory.jfields(this)
    invisible(this)
}
StoreAdminUserFactory.jnew_0 <- function() { this <- JR.newObject(StoreAdminUserFactory.jclass); StoreAdminUserFactory.jinit_0(this); this }

StoreAdminUserFactory.jvm_getInstance_0 <- function(this) {
        return(StoreAdminUser.jnew_0())
}
JR.defineMethod(StoreAdminUserFactory.jclass, "jm_getInstance_0", StoreAdminUserFactory.jvm_getInstance_0)

StoreAdminUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(StoreAdminUser.jnew_1(hashMap))
}
JR.defineMethod(StoreAdminUserFactory.jclass, "jm_getInstance_1", StoreAdminUserFactory.jvm_getInstance_1)



