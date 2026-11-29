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
# package org.allbinary.business.user.modules.admin.store.order.review

ReviewOrderStoreAdminUser.jclass <- JR.newClass("ReviewOrderStoreAdminUser", function() User.jclass, function() list(),
    list(), FALSE)
ReviewOrderStoreAdminUser.jclinitDone <- FALSE
ReviewOrderStoreAdminUser.jclinit <- function() {
    if (!ReviewOrderStoreAdminUser.jclinitDone) {
        ReviewOrderStoreAdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ReviewOrderStoreAdminUser.jfields <- function(this) {
    invisible(NULL)
}

ReviewOrderStoreAdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        ReviewOrderStoreAdminUser.jfields(this)
    invisible(this)
}
ReviewOrderStoreAdminUser.jnew_0 <- function() { this <- JR.newObject(ReviewOrderStoreAdminUser.jclass); ReviewOrderStoreAdminUser.jinit_0(this); this }

ReviewOrderStoreAdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        ReviewOrderStoreAdminUser.jfields(this)
    invisible(this)
}
ReviewOrderStoreAdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(ReviewOrderStoreAdminUser.jclass); ReviewOrderStoreAdminUser.jinit_1(this, jp1); this }

ReviewOrderStoreAdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(ReviewOrderStoreAdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(ReviewOrderStoreAdminUser.jclass, "jm_validateSession_1", ReviewOrderStoreAdminUser.jvm_validateSession_1)

ReviewOrderStoreAdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(ReviewOrderStoreAdminUser.jclass, "jm_updateSession_1", ReviewOrderStoreAdminUser.jvm_updateSession_1)



