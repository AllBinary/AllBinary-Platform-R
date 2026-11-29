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

NoThirdPartyStore.jclass <- JR.newClass("NoThirdPartyStore", function() ThirdPartyStore.jclass, function() list(),
    list(), FALSE)
NoThirdPartyStore.jclinitDone <- FALSE
NoThirdPartyStore.jclinit <- function() {
    if (!NoThirdPartyStore.jclinitDone) {
        NoThirdPartyStore.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

NoThirdPartyStore.jfields <- function(this) {
    invisible(NULL)
}

NoThirdPartyStore.jinit_0 <- function(this) {
        ThirdPartyStore.jinit_1(this, JR.get(StringUtil.jm_getInstance_0(), "EMPTY_STRING"))
        NoThirdPartyStore.jfields(this)
    invisible(this)
}
NoThirdPartyStore.jnew_0 <- function() { this <- JR.newObject(NoThirdPartyStore.jclass); NoThirdPartyStore.jinit_0(this); this }

NoThirdPartyStore.jvm_authorize_1 <- function(this, clientInformationInterface) {
        JR.send(this, "jm_setAuthorized_1", TRUE)
}
JR.defineMethod(NoThirdPartyStore.jclass, "jm_authorize_1", NoThirdPartyStore.jvm_authorize_1)



