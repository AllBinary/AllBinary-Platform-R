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
# package org.allbinary.business.user.modules.admin

AdminUser.jclass <- JR.newClass("AdminUser", function() User.jclass, function() list(),
    list(), FALSE)
AdminUser.jclinitDone <- FALSE
AdminUser.jclinit <- function() {
    if (!AdminUser.jclinitDone) {
        AdminUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AdminUser.jfields <- function(this) {
    invisible(NULL)
}

AdminUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        AdminUser.jfields(this)
    invisible(this)
}
AdminUser.jnew_0 <- function() { this <- JR.newObject(AdminUser.jclass); AdminUser.jinit_0(this); this }

AdminUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        AdminUser.jfields(this)
    invisible(this)
}
AdminUser.jnew_1 <- function(jp1) { this <- JR.newObject(AdminUser.jclass); AdminUser.jinit_1(this, jp1); this }

AdminUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(AdminUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(AdminUser.jclass, "jm_validateSession_1", AdminUser.jvm_validateSession_1)

AdminUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(AdminUser.jclass, "jm_updateSession_1", AdminUser.jvm_updateSession_1)



