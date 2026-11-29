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

AuthenticationRequestHelperFactory.jclass <- JR.newClass("AuthenticationRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
AuthenticationRequestHelperFactory.jcell_CLASSNAME <- NULL
AuthenticationRequestHelperFactory.jcell_FACTORYNAME <- NULL
AuthenticationRequestHelperFactory.jclinitDone <- FALSE
AuthenticationRequestHelperFactory.jclinit <- function() {
    if (!AuthenticationRequestHelperFactory.jclinitDone) {
        AuthenticationRequestHelperFactory.jclinitDone <<- TRUE
        AuthenticationRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.AuthenticationRequestHelper"
        AuthenticationRequestHelperFactory.jcell_FACTORYNAME <<- "AuthenticationRequestHelperFactory"
    }
    invisible(NULL)
}
AuthenticationRequestHelperFactory.jstatic_CLASSNAME <- function() { AuthenticationRequestHelperFactory.jclinit(); AuthenticationRequestHelperFactory.jcell_CLASSNAME }
AuthenticationRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { AuthenticationRequestHelperFactory.jclinit(); AuthenticationRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
AuthenticationRequestHelperFactory.jstatic_FACTORYNAME <- function() { AuthenticationRequestHelperFactory.jclinit(); AuthenticationRequestHelperFactory.jcell_FACTORYNAME }
AuthenticationRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { AuthenticationRequestHelperFactory.jclinit(); AuthenticationRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

AuthenticationRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

AuthenticationRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AuthenticationRequestHelperFactory.jfields(this)
    invisible(this)
}
AuthenticationRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(AuthenticationRequestHelperFactory.jclass); AuthenticationRequestHelperFactory.jinit_0(this); this }

AuthenticationRequestHelperFactory.jvm_getInstance_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(AuthenticationRequestHelperFactory.jclass, "jm_getInstance_2", AuthenticationRequestHelperFactory.jvm_getInstance_2)



