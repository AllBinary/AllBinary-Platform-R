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
# package org.allbinary.business.user.commerce.money.payment.types

AuthorizationType.jclass <- JR.newClass("AuthorizationType", function() JObject.jclass, function() list(),
    list(name = NULL), FALSE)
AuthorizationType.jclinitDone <- FALSE
AuthorizationType.jclinit <- function() {
    if (!AuthorizationType.jclinitDone) {
        AuthorizationType.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AuthorizationType.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
}

AuthorizationType.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    AuthorizationType.jfields(this)
        this$name <- name
    invisible(this)
}
AuthorizationType.jnew_1 <- function(jp1) { this <- JR.newObject(AuthorizationType.jclass); AuthorizationType.jinit_1(this, jp1); this }

AuthorizationType.jvm_toString_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(AuthorizationType.jclass, "jm_toString_0", AuthorizationType.jvm_toString_0)



