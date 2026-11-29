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

CustomerStoreAdminUser.jclass <- JR.newClass("CustomerStoreAdminUser", function() User.jclass, function() list(),
    list(), FALSE)
CustomerStoreAdminUser.jclinitDone <- FALSE
CustomerStoreAdminUser.jclinit <- function() {
    if (!CustomerStoreAdminUser.jclinitDone) {
        CustomerStoreAdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

CustomerStoreAdminUser.jfields <- function(this) {
    invisible(NULL)
}

CustomerStoreAdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        CustomerStoreAdminUser.jfields(this)
    invisible(this)
}
CustomerStoreAdminUser.jnew_0 <- function() { this <- JR.newObject(CustomerStoreAdminUser.jclass); CustomerStoreAdminUser.jinit_0(this); this }

CustomerStoreAdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        CustomerStoreAdminUser.jfields(this)
    invisible(this)
}
CustomerStoreAdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(CustomerStoreAdminUser.jclass); CustomerStoreAdminUser.jinit_1(this, jp1); this }

CustomerStoreAdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(CustomerStoreAdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(CustomerStoreAdminUser.jclass, "jm_validateSession_1", CustomerStoreAdminUser.jvm_validateSession_1)

CustomerStoreAdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(CustomerStoreAdminUser.jclass, "jm_updateSession_1", CustomerStoreAdminUser.jvm_updateSession_1)



