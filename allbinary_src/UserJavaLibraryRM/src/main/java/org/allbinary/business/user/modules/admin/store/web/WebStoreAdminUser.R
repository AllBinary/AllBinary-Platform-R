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

WebStoreAdminUser.jclass <- JR.newClass("WebStoreAdminUser", function() User.jclass, function() list(),
    list(), FALSE)
WebStoreAdminUser.jclinitDone <- FALSE
WebStoreAdminUser.jclinit <- function() {
    if (!WebStoreAdminUser.jclinitDone) {
        WebStoreAdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WebStoreAdminUser.jfields <- function(this) {
    invisible(NULL)
}

WebStoreAdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        WebStoreAdminUser.jfields(this)
    invisible(this)
}
WebStoreAdminUser.jnew_0 <- function() { this <- JR.newObject(WebStoreAdminUser.jclass); WebStoreAdminUser.jinit_0(this); this }

WebStoreAdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        WebStoreAdminUser.jfields(this)
    invisible(this)
}
WebStoreAdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(WebStoreAdminUser.jclass); WebStoreAdminUser.jinit_1(this, jp1); this }

WebStoreAdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(WebStoreAdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(WebStoreAdminUser.jclass, "jm_validateSession_1", WebStoreAdminUser.jvm_validateSession_1)

WebStoreAdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(WebStoreAdminUser.jclass, "jm_updateSession_1", WebStoreAdminUser.jvm_updateSession_1)



