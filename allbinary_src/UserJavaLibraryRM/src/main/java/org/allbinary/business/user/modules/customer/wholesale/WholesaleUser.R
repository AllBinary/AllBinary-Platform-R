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
# package org.allbinary.business.user.modules.customer.wholesale

WholesaleUser.jclass <- JR.newClass("WholesaleUser", function() User.jclass, function() list(),
    list(), FALSE)
WholesaleUser.jclinitDone <- FALSE
WholesaleUser.jclinit <- function() {
    if (!WholesaleUser.jclinitDone) {
        WholesaleUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WholesaleUser.jfields <- function(this) {
    invisible(NULL)
}

WholesaleUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        WholesaleUser.jfields(this)
    invisible(this)
}
WholesaleUser.jnew_0 <- function() { this <- JR.newObject(WholesaleUser.jclass); WholesaleUser.jinit_0(this); this }

WholesaleUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        WholesaleUser.jfields(this)
    invisible(this)
}
WholesaleUser.jnew_1 <- function(jp1) { this <- JR.newObject(WholesaleUser.jclass); WholesaleUser.jinit_1(this, jp1); this }

WholesaleUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(WholesaleUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(WholesaleUser.jclass, "jm_validateSession_1", WholesaleUser.jvm_validateSession_1)

WholesaleUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(WholesaleUser.jclass, "jm_updateSession_1", WholesaleUser.jvm_updateSession_1)



