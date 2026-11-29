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

UserHelperFactory.jclass <- JR.newClass("UserHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
UserHelperFactory.jcell_CLASSNAME <- NULL
UserHelperFactory.jcell_FACTORYNAME <- NULL
UserHelperFactory.jclinitDone <- FALSE
UserHelperFactory.jclinit <- function() {
    if (!UserHelperFactory.jclinitDone) {
        UserHelperFactory.jclinitDone <<- TRUE
        UserHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.UserHelper"
        UserHelperFactory.jcell_FACTORYNAME <<- "UserHelperFactory"
    }
    invisible(NULL)
}
UserHelperFactory.jstatic_CLASSNAME <- function() { UserHelperFactory.jclinit(); UserHelperFactory.jcell_CLASSNAME }
UserHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { UserHelperFactory.jclinit(); UserHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
UserHelperFactory.jstatic_FACTORYNAME <- function() { UserHelperFactory.jclinit(); UserHelperFactory.jcell_FACTORYNAME }
UserHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { UserHelperFactory.jclinit(); UserHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

UserHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

UserHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    UserHelperFactory.jfields(this)
    invisible(this)
}
UserHelperFactory.jnew_0 <- function() { this <- JR.newObject(UserHelperFactory.jclass); UserHelperFactory.jinit_0(this); this }

UserHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(UserHelperFactory.jstatic_FACTORYNAME(), UserHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(UserHelperFactory.jclass, "jm_getInstance_2", UserHelperFactory.jvm_getInstance_2)



