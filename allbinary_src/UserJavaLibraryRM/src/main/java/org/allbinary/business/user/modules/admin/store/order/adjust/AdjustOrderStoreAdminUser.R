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

AdjustOrderStoreAdminUser.jclass <- JR.newClass("AdjustOrderStoreAdminUser", function() User.jclass, function() list(),
    list(), FALSE)
AdjustOrderStoreAdminUser.jclinitDone <- FALSE
AdjustOrderStoreAdminUser.jclinit <- function() {
    if (!AdjustOrderStoreAdminUser.jclinitDone) {
        AdjustOrderStoreAdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdjustOrderStoreAdminUser.jfields <- function(this) {
    invisible(NULL)
}

AdjustOrderStoreAdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        AdjustOrderStoreAdminUser.jfields(this)
    invisible(this)
}
AdjustOrderStoreAdminUser.jnew_0 <- function() { this <- JR.newObject(AdjustOrderStoreAdminUser.jclass); AdjustOrderStoreAdminUser.jinit_0(this); this }

AdjustOrderStoreAdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        AdjustOrderStoreAdminUser.jfields(this)
    invisible(this)
}
AdjustOrderStoreAdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(AdjustOrderStoreAdminUser.jclass); AdjustOrderStoreAdminUser.jinit_1(this, jp1); this }

AdjustOrderStoreAdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(AdjustOrderStoreAdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(AdjustOrderStoreAdminUser.jclass, "jm_validateSession_1", AdjustOrderStoreAdminUser.jvm_validateSession_1)

AdjustOrderStoreAdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(AdjustOrderStoreAdminUser.jclass, "jm_updateSession_1", AdjustOrderStoreAdminUser.jvm_updateSession_1)



