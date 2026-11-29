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

SubscriberUser.jclass <- JR.newClass("SubscriberUser", function() User.jclass, function() list(),
    list(subscription = NULL), FALSE)
SubscriberUser.jclinitDone <- FALSE
SubscriberUser.jclinit <- function() {
    if (!SubscriberUser.jclinitDone) {
        SubscriberUser.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

SubscriberUser.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

SubscriberUser.jinit_0 <- function(this) {
        User.jinit_0(this)
        SubscriberUser.jfields(this)
        this$subscription <- Subscription.jnew_0()
    invisible(this)
}
SubscriberUser.jnew_0 <- function() { this <- JR.newObject(SubscriberUser.jclass); SubscriberUser.jinit_0(this); this }

SubscriberUser.jinit_1 <- function(this, userHashMap) {
        User.jinit_1(this, userHashMap)
        SubscriberUser.jfields(this)
        this$subscription <- Subscription.jnew_0()
    invisible(this)
}
SubscriberUser.jnew_1 <- function(jp1) { this <- JR.newObject(SubscriberUser.jclass); SubscriberUser.jinit_1(this, jp1); this }

SubscriberUser.jvm_validateSession_1 <- function(this, weblisketSession) {
        JR.sendSuper(SubscriberUser.jclass, this, "jm_validateSession_1", weblisketSession)
        JR.send(this, "jm_updateSession_1", weblisketSession)
}
JR.defineMethod(SubscriberUser.jclass, "jm_validateSession_1", SubscriberUser.jvm_validateSession_1)

SubscriberUser.jvm_updateSession_1 <- function(this, weblisketSession) {
        JR.send(weblisketSession, "jm_setStoreName_1", JR.send(this, "jm_getPermissions_0"))
}
JR.defineMethod(SubscriberUser.jclass, "jm_updateSession_1", SubscriberUser.jvm_updateSession_1)

SubscriberUser.jvm_isSessionValid_0 <- function(this) {
        return(JR.send(this$subscription, "jm_isSubscribed_0"))
}
JR.defineMethod(SubscriberUser.jclass, "jm_isSessionValid_0", SubscriberUser.jvm_isSessionValid_0)



