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
# package org.allbinary.business.user.modules.admin.store.web.wizard

WizardWebStoreAdminUser.jclass <- JR.newClass("WizardWebStoreAdminUser", function() User.jclass, function() list(),
    list(), FALSE)
WizardWebStoreAdminUser.jclinitDone <- FALSE
WizardWebStoreAdminUser.jclinit <- function() {
    if (!WizardWebStoreAdminUser.jclinitDone) {
        WizardWebStoreAdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WizardWebStoreAdminUser.jfields <- function(this) {
    invisible(NULL)
}

WizardWebStoreAdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        WizardWebStoreAdminUser.jfields(this)
    invisible(this)
}
WizardWebStoreAdminUser.jnew_0 <- function() { this <- JR.newObject(WizardWebStoreAdminUser.jclass); WizardWebStoreAdminUser.jinit_0(this); this }

WizardWebStoreAdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        WizardWebStoreAdminUser.jfields(this)
    invisible(this)
}
WizardWebStoreAdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(WizardWebStoreAdminUser.jclass); WizardWebStoreAdminUser.jinit_1(this, jp1); this }

WizardWebStoreAdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(WizardWebStoreAdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(WizardWebStoreAdminUser.jclass, "jm_validateSession_1", WizardWebStoreAdminUser.jvm_validateSession_1)

WizardWebStoreAdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(WizardWebStoreAdminUser.jclass, "jm_updateSession_1", WizardWebStoreAdminUser.jvm_updateSession_1)



