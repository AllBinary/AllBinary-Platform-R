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
# package org.allbinary.business.user.subscription

Subscription.jclass <- JR.newClass("Subscription", function() JObject.jclass, function() list(),
    list(), FALSE)
Subscription.jclinitDone <- FALSE
Subscription.jclinit <- function() {
    if (!Subscription.jclinitDone) {
        Subscription.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

Subscription.jfields <- function(this) {
    invisible(NULL)
}

Subscription.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    Subscription.jfields(this)
    invisible(this)
}
Subscription.jnew_0 <- function() { this <- JR.newObject(Subscription.jclass); Subscription.jinit_0(this); this }

Subscription.jvm_isSubscribed_0 <- function(this) {
        return(TRUE)
}
JR.defineMethod(Subscription.jclass, "jm_isSubscribed_0", Subscription.jvm_isSubscribed_0)



