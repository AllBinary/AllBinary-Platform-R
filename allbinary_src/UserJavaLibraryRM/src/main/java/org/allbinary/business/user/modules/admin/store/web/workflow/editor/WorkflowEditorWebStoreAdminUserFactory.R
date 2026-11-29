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

WorkflowEditorWebStoreAdminUserFactory.jclass <- JR.newClass("WorkflowEditorWebStoreAdminUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
WorkflowEditorWebStoreAdminUserFactory.jclinitDone <- FALSE
WorkflowEditorWebStoreAdminUserFactory.jclinit <- function() {
    if (!WorkflowEditorWebStoreAdminUserFactory.jclinitDone) {
        WorkflowEditorWebStoreAdminUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WorkflowEditorWebStoreAdminUserFactory.jfields <- function(this) {
    invisible(NULL)
}

WorkflowEditorWebStoreAdminUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WorkflowEditorWebStoreAdminUserFactory.jfields(this)
    invisible(this)
}
WorkflowEditorWebStoreAdminUserFactory.jnew_0 <- function() { this <- JR.newObject(WorkflowEditorWebStoreAdminUserFactory.jclass); WorkflowEditorWebStoreAdminUserFactory.jinit_0(this); this }

WorkflowEditorWebStoreAdminUserFactory.jvm_getInstance_0 <- function(this) {
        return(WorkflowEditorWebStoreAdminUser.jnew_0())
}
JR.defineMethod(WorkflowEditorWebStoreAdminUserFactory.jclass, "jm_getInstance_0", WorkflowEditorWebStoreAdminUserFactory.jvm_getInstance_0)

WorkflowEditorWebStoreAdminUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(WorkflowEditorWebStoreAdminUser.jnew_1(hashMap))
}
JR.defineMethod(WorkflowEditorWebStoreAdminUserFactory.jclass, "jm_getInstance_1", WorkflowEditorWebStoreAdminUserFactory.jvm_getInstance_1)



