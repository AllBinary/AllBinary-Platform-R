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

ViewEditorWebStoreAdminUserFactory.jclass <- JR.newClass("ViewEditorWebStoreAdminUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
ViewEditorWebStoreAdminUserFactory.jclinitDone <- FALSE
ViewEditorWebStoreAdminUserFactory.jclinit <- function() {
    if (!ViewEditorWebStoreAdminUserFactory.jclinitDone) {
        ViewEditorWebStoreAdminUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ViewEditorWebStoreAdminUserFactory.jfields <- function(this) {
    invisible(NULL)
}

ViewEditorWebStoreAdminUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    ViewEditorWebStoreAdminUserFactory.jfields(this)
    invisible(this)
}
ViewEditorWebStoreAdminUserFactory.jnew_0 <- function() { this <- JR.newObject(ViewEditorWebStoreAdminUserFactory.jclass); ViewEditorWebStoreAdminUserFactory.jinit_0(this); this }

ViewEditorWebStoreAdminUserFactory.jvm_getInstance_0 <- function(this) {
        return(ViewEditorWebStoreAdminUser.jnew_0())
}
JR.defineMethod(ViewEditorWebStoreAdminUserFactory.jclass, "jm_getInstance_0", ViewEditorWebStoreAdminUserFactory.jvm_getInstance_0)

ViewEditorWebStoreAdminUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(ViewEditorWebStoreAdminUser.jnew_1(hashMap))
}
JR.defineMethod(ViewEditorWebStoreAdminUserFactory.jclass, "jm_getInstance_1", ViewEditorWebStoreAdminUserFactory.jvm_getInstance_1)



