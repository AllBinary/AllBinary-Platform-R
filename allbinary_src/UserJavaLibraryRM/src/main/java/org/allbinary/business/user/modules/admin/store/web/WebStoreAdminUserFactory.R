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
# package org.allbinary.business.user.modules.admin.store.web

WebStoreAdminUserFactory.jclass <- JR.newClass("WebStoreAdminUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
WebStoreAdminUserFactory.jclinitDone <- FALSE
WebStoreAdminUserFactory.jclinit <- function() {
    if (!WebStoreAdminUserFactory.jclinitDone) {
        WebStoreAdminUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WebStoreAdminUserFactory.jfields <- function(this) {
    invisible(NULL)
}

WebStoreAdminUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WebStoreAdminUserFactory.jfields(this)
    invisible(this)
}
WebStoreAdminUserFactory.jnew_0 <- function() { this <- JR.newObject(WebStoreAdminUserFactory.jclass); WebStoreAdminUserFactory.jinit_0(this); this }

WebStoreAdminUserFactory.jvm_getInstance_0 <- function(this) {
        return(WebStoreAdminUser.jnew_0())
}
JR.defineMethod(WebStoreAdminUserFactory.jclass, "jm_getInstance_0", WebStoreAdminUserFactory.jvm_getInstance_0)

WebStoreAdminUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(WebStoreAdminUser.jnew_1(hashMap))
}
JR.defineMethod(WebStoreAdminUserFactory.jclass, "jm_getInstance_1", WebStoreAdminUserFactory.jvm_getInstance_1)



