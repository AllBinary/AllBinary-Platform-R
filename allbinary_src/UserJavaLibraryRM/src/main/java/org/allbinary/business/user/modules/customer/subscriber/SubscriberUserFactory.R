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
# package org.allbinary.business.user.modules.customer.subscriber

SubscriberUserFactory.jclass <- JR.newClass("SubscriberUserFactory", function() JObject.jclass, function() list(UserFactoryInterface.jclass),
    list(), FALSE)
SubscriberUserFactory.jclinitDone <- FALSE
SubscriberUserFactory.jclinit <- function() {
    if (!SubscriberUserFactory.jclinitDone) {
        SubscriberUserFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SubscriberUserFactory.jfields <- function(this) {
    invisible(NULL)
}

SubscriberUserFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SubscriberUserFactory.jfields(this)
    invisible(this)
}
SubscriberUserFactory.jnew_0 <- function() { this <- JR.newObject(SubscriberUserFactory.jclass); SubscriberUserFactory.jinit_0(this); this }

SubscriberUserFactory.jvm_getInstance_0 <- function(this) {
        return(SubscriberUser.jnew_0())
}
JR.defineMethod(SubscriberUserFactory.jclass, "jm_getInstance_0", SubscriberUserFactory.jvm_getInstance_0)

SubscriberUserFactory.jvm_getInstance_1 <- function(this, hashMap) {
        return(SubscriberUser.jnew_1(hashMap))
}
JR.defineMethod(SubscriberUserFactory.jclass, "jm_getInstance_1", SubscriberUserFactory.jvm_getInstance_1)



