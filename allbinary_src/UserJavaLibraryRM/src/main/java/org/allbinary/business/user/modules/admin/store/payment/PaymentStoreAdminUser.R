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

PaymentStoreAdminUser.jclass <- JR.newClass("PaymentStoreAdminUser", function() User.jclass, function() list(),
    list(), FALSE)
PaymentStoreAdminUser.jclinitDone <- FALSE
PaymentStoreAdminUser.jclinit <- function() {
    if (!PaymentStoreAdminUser.jclinitDone) {
        PaymentStoreAdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

PaymentStoreAdminUser.jfields <- function(this) {
    invisible(NULL)
}

PaymentStoreAdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        PaymentStoreAdminUser.jfields(this)
    invisible(this)
}
PaymentStoreAdminUser.jnew_0 <- function() { this <- JR.newObject(PaymentStoreAdminUser.jclass); PaymentStoreAdminUser.jinit_0(this); this }

PaymentStoreAdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        PaymentStoreAdminUser.jfields(this)
    invisible(this)
}
PaymentStoreAdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(PaymentStoreAdminUser.jclass); PaymentStoreAdminUser.jinit_1(this, jp1); this }

PaymentStoreAdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(PaymentStoreAdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(PaymentStoreAdminUser.jclass, "jm_validateSession_1", PaymentStoreAdminUser.jvm_validateSession_1)

PaymentStoreAdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(PaymentStoreAdminUser.jclass, "jm_updateSession_1", PaymentStoreAdminUser.jvm_updateSession_1)



