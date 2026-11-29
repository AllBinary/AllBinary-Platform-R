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
# package org.allbinary.business.user.modules.admin.store.web.view.editor

ViewEditorWebStoreAdminUser.jclass <- JR.newClass("ViewEditorWebStoreAdminUser", function() User.jclass, function() list(),
    list(), FALSE)
ViewEditorWebStoreAdminUser.jclinitDone <- FALSE
ViewEditorWebStoreAdminUser.jclinit <- function() {
    if (!ViewEditorWebStoreAdminUser.jclinitDone) {
        ViewEditorWebStoreAdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ViewEditorWebStoreAdminUser.jfields <- function(this) {
    invisible(NULL)
}

ViewEditorWebStoreAdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        ViewEditorWebStoreAdminUser.jfields(this)
    invisible(this)
}
ViewEditorWebStoreAdminUser.jnew_0 <- function() { this <- JR.newObject(ViewEditorWebStoreAdminUser.jclass); ViewEditorWebStoreAdminUser.jinit_0(this); this }

ViewEditorWebStoreAdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        ViewEditorWebStoreAdminUser.jfields(this)
    invisible(this)
}
ViewEditorWebStoreAdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(ViewEditorWebStoreAdminUser.jclass); ViewEditorWebStoreAdminUser.jinit_1(this, jp1); this }

ViewEditorWebStoreAdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(ViewEditorWebStoreAdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(ViewEditorWebStoreAdminUser.jclass, "jm_validateSession_1", ViewEditorWebStoreAdminUser.jvm_validateSession_1)

ViewEditorWebStoreAdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(ViewEditorWebStoreAdminUser.jclass, "jm_updateSession_1", ViewEditorWebStoreAdminUser.jvm_updateSession_1)



