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
# package org.allbinary.thirdparty.store

ThirdPartyStore.jclass <- JR.newClass("ThirdPartyStore", function() JObject.jclass, function() list(),
    list(authorized = FALSE, name = NULL), FALSE)
ThirdPartyStore.jclinitDone <- FALSE
ThirdPartyStore.jclinit <- function() {
    if (!ThirdPartyStore.jclinitDone) {
        ThirdPartyStore.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

ThirdPartyStore.jfields <- function(this) {
    invisible(NULL)
    invisible(NULL)
    invisible(NULL)
}

ThirdPartyStore.jinit_1 <- function(this, name) {
    JObject.jinit_0(this)
    ThirdPartyStore.jfields(this)
        this$name <- name
    invisible(this)
}
ThirdPartyStore.jnew_1 <- function(jp1) { this <- JR.newObject(ThirdPartyStore.jclass); ThirdPartyStore.jinit_1(this, jp1); this }

ThirdPartyStore.jvm_authorize_1 <- function(this, clientInformationInterface) {
}
JR.defineMethod(ThirdPartyStore.jclass, "jm_authorize_1", ThirdPartyStore.jvm_authorize_1)

ThirdPartyStore.jvm_isAuthorized_0 <- function(this) {
        return(this$authorized)
}
JR.defineMethod(ThirdPartyStore.jclass, "jm_isAuthorized_0", ThirdPartyStore.jvm_isAuthorized_0)

ThirdPartyStore.jvm_setAuthorized_1 <- function(this, authorized) {
        this$authorized <- authorized
}
JR.defineMethod(ThirdPartyStore.jclass, "jm_setAuthorized_1", ThirdPartyStore.jvm_setAuthorized_1)

ThirdPartyStore.jvm_getName_0 <- function(this) {
        return(this$name)
}
JR.defineMethod(ThirdPartyStore.jclass, "jm_getName_0", ThirdPartyStore.jvm_getName_0)



