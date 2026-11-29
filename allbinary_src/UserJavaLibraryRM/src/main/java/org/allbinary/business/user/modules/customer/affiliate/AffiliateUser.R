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
# package org.allbinary.business.user.modules.customer.affiliate

AffiliateUser.jclass <- JR.newClass("AffiliateUser", function() User.jclass, function() list(),
    list(affiliateSales = NULL), FALSE)
AffiliateUser.jclinitDone <- FALSE
AffiliateUser.jclinit <- function() {
    if (!AffiliateUser.jclinitDone) {
        AffiliateUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AffiliateUser.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AffiliateUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        AffiliateUser.jfields(this)
        this$affiliateSales <- AffiliateSales.jnew_0()
    invisible(this)
}
AffiliateUser.jnew_0 <- function() { this <- JR.newObject(AffiliateUser.jclass); AffiliateUser.jinit_0(this); this }

AffiliateUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        AffiliateUser.jfields(this)
        this$affiliateSales <- AffiliateSales.jnew_0()
    invisible(this)
}
AffiliateUser.jnew_1 <- function(jp1) { this <- JR.newObject(AffiliateUser.jclass); AffiliateUser.jinit_1(this, jp1); this }

AffiliateUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(AffiliateUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(AffiliateUser.jclass, "jm_validateSession_1", AffiliateUser.jvm_validateSession_1)

AffiliateUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(AffiliateUser.jclass, "jm_updateSession_1", AffiliateUser.jvm_updateSession_1)

AffiliateUser.jvm_isSessionValid_0 <- function(this) {
        return(JR.send(this$affiliateSales, "jm_isValid_0"))
}
JR.defineMethod(AffiliateUser.jclass, "jm_isSessionValid_0", AffiliateUser.jvm_isSessionValid_0)



