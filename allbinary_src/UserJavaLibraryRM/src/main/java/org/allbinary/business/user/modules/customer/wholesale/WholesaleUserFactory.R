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

WholesaleUserFactory.jclass <- JR.newClass("WholesaleUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
WholesaleUserFactory.jclinitDone <- FALSE
WholesaleUserFactory.jclinit <- function() {
    if (!WholesaleUserFactory.jclinitDone) {
        WholesaleUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

WholesaleUserFactory.jfields <- function(this) {
    invisible(NULL)
}

WholesaleUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    WholesaleUserFactory.jfields(this)
    invisible(this)
}
WholesaleUserFactory.jnew_0 <- function() { this <- JR.newObject(WholesaleUserFactory.jclass); WholesaleUserFactory.jinit_0(this); this }

WholesaleUserFactory.jvm_getInstance_0 <- function(this) {
        return(WholesaleUser.jnew_0())
}
JR.defineMethod(WholesaleUserFactory.jclass, "jm_getInstance_0", WholesaleUserFactory.jvm_getInstance_0)

WholesaleUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(WholesaleUser.jnew_1(hashMap))
}
JR.defineMethod(WholesaleUserFactory.jclass, "jm_getInstance_1", WholesaleUserFactory.jvm_getInstance_1)



