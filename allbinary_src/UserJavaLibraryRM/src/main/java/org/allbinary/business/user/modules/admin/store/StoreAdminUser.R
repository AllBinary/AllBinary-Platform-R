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

StoreAdminUser.jclass <- JR.newClass("StoreAdminUser", function() User.jclass, function() list(),
    list(), FALSE)
StoreAdminUser.jclinitDone <- FALSE
StoreAdminUser.jclinit <- function() {
    if (!StoreAdminUser.jclinitDone) {
        StoreAdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

StoreAdminUser.jfields <- function(this) {
    invisible(NULL)
}

StoreAdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        StoreAdminUser.jfields(this)
    invisible(this)
}
StoreAdminUser.jnew_0 <- function() { this <- JR.newObject(StoreAdminUser.jclass); StoreAdminUser.jinit_0(this); this }

StoreAdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        StoreAdminUser.jfields(this)
    invisible(this)
}
StoreAdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(StoreAdminUser.jclass); StoreAdminUser.jinit_1(this, jp1); this }

StoreAdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(StoreAdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(StoreAdminUser.jclass, "jm_validateSession_1", StoreAdminUser.jvm_validateSession_1)

StoreAdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(StoreAdminUser.jclass, "jm_updateSession_1", StoreAdminUser.jvm_updateSession_1)



