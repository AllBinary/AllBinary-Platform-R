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

ProductStoreAdminUser.jclass <- JR.newClass("ProductStoreAdminUser", function() User.jclass, function() list(),
    list(), FALSE)
ProductStoreAdminUser.jclinitDone <- FALSE
ProductStoreAdminUser.jclinit <- function() {
    if (!ProductStoreAdminUser.jclinitDone) {
        ProductStoreAdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ProductStoreAdminUser.jfields <- function(this) {
    invisible(NULL)
}

ProductStoreAdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        ProductStoreAdminUser.jfields(this)
    invisible(this)
}
ProductStoreAdminUser.jnew_0 <- function() { this <- JR.newObject(ProductStoreAdminUser.jclass); ProductStoreAdminUser.jinit_0(this); this }

ProductStoreAdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        ProductStoreAdminUser.jfields(this)
    invisible(this)
}
ProductStoreAdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(ProductStoreAdminUser.jclass); ProductStoreAdminUser.jinit_1(this, jp1); this }

ProductStoreAdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(ProductStoreAdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(ProductStoreAdminUser.jclass, "jm_validateSession_1", ProductStoreAdminUser.jvm_validateSession_1)

ProductStoreAdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(ProductStoreAdminUser.jclass, "jm_updateSession_1", ProductStoreAdminUser.jvm_updateSession_1)



