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
# package org.allbinary.business.user.modules.admin.store.web.workflow.editor

WorkflowEditorWebStoreAdminUser.jclass <- JR.newClass("WorkflowEditorWebStoreAdminUser", function() User.jclass, function() list(),
    list(), FALSE)
WorkflowEditorWebStoreAdminUser.jclinitDone <- FALSE
WorkflowEditorWebStoreAdminUser.jclinit <- function() {
    if (!WorkflowEditorWebStoreAdminUser.jclinitDone) {
        WorkflowEditorWebStoreAdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WorkflowEditorWebStoreAdminUser.jfields <- function(this) {
    invisible(NULL)
}

WorkflowEditorWebStoreAdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        WorkflowEditorWebStoreAdminUser.jfields(this)
    invisible(this)
}
WorkflowEditorWebStoreAdminUser.jnew_0 <- function() { this <- JR.newObject(WorkflowEditorWebStoreAdminUser.jclass); WorkflowEditorWebStoreAdminUser.jinit_0(this); this }

WorkflowEditorWebStoreAdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        WorkflowEditorWebStoreAdminUser.jfields(this)
    invisible(this)
}
WorkflowEditorWebStoreAdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(WorkflowEditorWebStoreAdminUser.jclass); WorkflowEditorWebStoreAdminUser.jinit_1(this, jp1); this }

WorkflowEditorWebStoreAdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(WorkflowEditorWebStoreAdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(WorkflowEditorWebStoreAdminUser.jclass, "jm_validateSession_1", WorkflowEditorWebStoreAdminUser.jvm_validateSession_1)

WorkflowEditorWebStoreAdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(WorkflowEditorWebStoreAdminUser.jclass, "jm_updateSession_1", WorkflowEditorWebStoreAdminUser.jvm_updateSession_1)



