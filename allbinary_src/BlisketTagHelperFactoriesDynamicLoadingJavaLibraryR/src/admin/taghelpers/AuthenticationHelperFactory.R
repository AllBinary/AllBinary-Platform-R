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

AuthenticationHelperFactory.jclass <- JR.newClass("AuthenticationHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
AuthenticationHelperFactory.jcell_CLASSNAME <- NULL
AuthenticationHelperFactory.jcell_FACTORYNAME <- NULL
AuthenticationHelperFactory.jclinitDone <- FALSE
AuthenticationHelperFactory.jclinit <- function() {
    if (!AuthenticationHelperFactory.jclinitDone) {
        AuthenticationHelperFactory.jclinitDone <<- TRUE
        AuthenticationHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.AuthenticationHelper"
        AuthenticationHelperFactory.jcell_FACTORYNAME <<- "AuthenticationHelperFactory"
    }
    invisible(NULL)
}
AuthenticationHelperFactory.jstatic_CLASSNAME <- function() { AuthenticationHelperFactory.jclinit(); AuthenticationHelperFactory.jcell_CLASSNAME }
AuthenticationHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { AuthenticationHelperFactory.jclinit(); AuthenticationHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
AuthenticationHelperFactory.jstatic_FACTORYNAME <- function() { AuthenticationHelperFactory.jclinit(); AuthenticationHelperFactory.jcell_FACTORYNAME }
AuthenticationHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { AuthenticationHelperFactory.jclinit(); AuthenticationHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

AuthenticationHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

AuthenticationHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    AuthenticationHelperFactory.jfields(this)
    invisible(this)
}
AuthenticationHelperFactory.jnew_0 <- function() { this <- JR.newObject(AuthenticationHelperFactory.jclass); AuthenticationHelperFactory.jinit_0(this); this }

AuthenticationHelperFactory.jvm_getInstance_2 <- function(this, jp1, jp2) {
}
JR.defineMethod(AuthenticationHelperFactory.jclass, "jm_getInstance_2", AuthenticationHelperFactory.jvm_getInstance_2)



