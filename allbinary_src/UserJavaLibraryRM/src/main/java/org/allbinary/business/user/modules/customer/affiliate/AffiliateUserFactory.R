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

AffiliateUserFactory.jclass <- JR.newClass("AffiliateUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
AffiliateUserFactory.jclinitDone <- FALSE
AffiliateUserFactory.jclinit <- function() {
    if (!AffiliateUserFactory.jclinitDone) {
        AffiliateUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AffiliateUserFactory.jfields <- function(this) {
    invisible(NULL)
}

AffiliateUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AffiliateUserFactory.jfields(this)
    invisible(this)
}
AffiliateUserFactory.jnew_0 <- function() { this <- JR.newObject(AffiliateUserFactory.jclass); AffiliateUserFactory.jinit_0(this); this }

AffiliateUserFactory.jvm_getInstance_0 <- function(this) {
        return(AffiliateUser.jnew_0())
}
JR.defineMethod(AffiliateUserFactory.jclass, "jm_getInstance_0", AffiliateUserFactory.jvm_getInstance_0)

AffiliateUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(AffiliateUser.jnew_1(hashMap))
}
JR.defineMethod(AffiliateUserFactory.jclass, "jm_getInstance_1", AffiliateUserFactory.jvm_getInstance_1)



