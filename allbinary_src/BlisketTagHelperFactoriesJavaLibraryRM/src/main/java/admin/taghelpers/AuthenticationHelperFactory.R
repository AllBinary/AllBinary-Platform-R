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

AuthenticationHelperFactory.jclass <- JR.newClass("AuthenticationHelperFactory", function() TagHelperFactory.jclass, function() list(),
    list(logUtil = NULL), FALSE)
AuthenticationHelperFactory.jclinitDone <- FALSE
AuthenticationHelperFactory.jclinit <- function() {
    if (!AuthenticationHelperFactory.jclinitDone) {
        AuthenticationHelperFactory.jclinitDone <<- TRUE
    }
    invisible(NULL)
}

AuthenticationHelperFactory.jfields <- function(this) {
    this$logUtil <- LogUtil.jm_getInstance_0()
    invisible(NULL)
}

AuthenticationHelperFactory.jinit_0 <- function(this) {
    TagHelperFactory.jinit_0(this)
    AuthenticationHelperFactory.jfields(this)
    invisible(this)
}
AuthenticationHelperFactory.jnew_0 <- function() { this <- JR.newObject(AuthenticationHelperFactory.jclass); AuthenticationHelperFactory.jinit_0(this); this }

AuthenticationHelperFactory.jvm_getInstance_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(AuthenticationHelperFactory.jclass, "jm_getInstance_2", AuthenticationHelperFactory.jvm_getInstance_2)



