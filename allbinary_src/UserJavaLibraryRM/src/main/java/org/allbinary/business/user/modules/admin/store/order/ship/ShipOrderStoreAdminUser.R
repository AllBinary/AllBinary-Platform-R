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

ShipOrderStoreAdminUser.jclass <- JR.newClass("ShipOrderStoreAdminUser", function() User.jclass, function() list(),
    list(), FALSE)
ShipOrderStoreAdminUser.jclinitDone <- FALSE
ShipOrderStoreAdminUser.jclinit <- function() {
    if (!ShipOrderStoreAdminUser.jclinitDone) {
        ShipOrderStoreAdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ShipOrderStoreAdminUser.jfields <- function(this) {
    invisible(NULL)
}

ShipOrderStoreAdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        ShipOrderStoreAdminUser.jfields(this)
    invisible(this)
}
ShipOrderStoreAdminUser.jnew_0 <- function() { this <- JR.newObject(ShipOrderStoreAdminUser.jclass); ShipOrderStoreAdminUser.jinit_0(this); this }

ShipOrderStoreAdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        ShipOrderStoreAdminUser.jfields(this)
    invisible(this)
}
ShipOrderStoreAdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(ShipOrderStoreAdminUser.jclass); ShipOrderStoreAdminUser.jinit_1(this, jp1); this }

ShipOrderStoreAdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(ShipOrderStoreAdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(ShipOrderStoreAdminUser.jclass, "jm_validateSession_1", ShipOrderStoreAdminUser.jvm_validateSession_1)

ShipOrderStoreAdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(ShipOrderStoreAdminUser.jclass, "jm_updateSession_1", ShipOrderStoreAdminUser.jvm_updateSession_1)



