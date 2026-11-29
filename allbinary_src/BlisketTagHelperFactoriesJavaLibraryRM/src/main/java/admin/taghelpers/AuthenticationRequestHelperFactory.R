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
# package admin.taghelpers

AuthenticationRequestHelperFactory.jclass <- JR.newClass("AuthenticationRequestHelperFactory", function() TagHelperFactory.jclass, function() list(),
    list(logUtil = NULL), FALSE)
AuthenticationRequestHelperFactory.jclinitDone <- FALSE
AuthenticationRequestHelperFactory.jclinit <- function() {
    if (!AuthenticationRequestHelperFactory.jclinitDone) {
        AuthenticationRequestHelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AuthenticationRequestHelperFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

AuthenticationRequestHelperFactory.jinit_0 <- function(this) {
    TagHelperFactory.jinit_0(this)
    AuthenticationRequestHelperFactory.jfields(this)
    invisible(this)
}
AuthenticationRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(AuthenticationRequestHelperFactory.jclass); AuthenticationRequestHelperFactory.jinit_0(this); this }

AuthenticationRequestHelperFactory.jvm_getInstance_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(AuthenticationRequestHelperFactory.jclass, "jm_getInstance_2", AuthenticationRequestHelperFactory.jvm_getInstance_2)



