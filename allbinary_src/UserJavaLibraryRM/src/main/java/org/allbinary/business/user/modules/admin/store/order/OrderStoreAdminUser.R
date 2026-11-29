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

OrderStoreAdminUser.jclass <- JR.newClass("OrderStoreAdminUser", function() User.jclass, function() list(),
    list(), FALSE)
OrderStoreAdminUser.jclinitDone <- FALSE
OrderStoreAdminUser.jclinit <- function() {
    if (!OrderStoreAdminUser.jclinitDone) {
        OrderStoreAdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

OrderStoreAdminUser.jfields <- function(this) {
    invisible(NULL)
}

OrderStoreAdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        OrderStoreAdminUser.jfields(this)
    invisible(this)
}
OrderStoreAdminUser.jnew_0 <- function() { this <- JR.newObject(OrderStoreAdminUser.jclass); OrderStoreAdminUser.jinit_0(this); this }

OrderStoreAdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        OrderStoreAdminUser.jfields(this)
    invisible(this)
}
OrderStoreAdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(OrderStoreAdminUser.jclass); OrderStoreAdminUser.jinit_1(this, jp1); this }

OrderStoreAdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(OrderStoreAdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(OrderStoreAdminUser.jclass, "jm_validateSession_1", OrderStoreAdminUser.jvm_validateSession_1)

OrderStoreAdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(OrderStoreAdminUser.jclass, "jm_updateSession_1", OrderStoreAdminUser.jvm_updateSession_1)



