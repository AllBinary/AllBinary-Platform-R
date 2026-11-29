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

PermissionItemsHelperFactory.jclass <- JR.newClass("PermissionItemsHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
PermissionItemsHelperFactory.jcell_CLASSNAME <- NULL
PermissionItemsHelperFactory.jcell_FACTORYNAME <- NULL
PermissionItemsHelperFactory.jclinitDone <- FALSE
PermissionItemsHelperFactory.jclinit <- function() {
    if (!PermissionItemsHelperFactory.jclinitDone) {
        PermissionItemsHelperFactory.jclinitDone <<- TRUE
        PermissionItemsHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.PermissionItemsHelper"
        PermissionItemsHelperFactory.jcell_FACTORYNAME <<- "PermissionItemsHelperFactory"
    }
    invisible(NULL)
}
PermissionItemsHelperFactory.jstatic_CLASSNAME <- function() { PermissionItemsHelperFactory.jclinit(); PermissionItemsHelperFactory.jcell_CLASSNAME }
PermissionItemsHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { PermissionItemsHelperFactory.jclinit(); PermissionItemsHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
PermissionItemsHelperFactory.jstatic_FACTORYNAME <- function() { PermissionItemsHelperFactory.jclinit(); PermissionItemsHelperFactory.jcell_FACTORYNAME }
PermissionItemsHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { PermissionItemsHelperFactory.jclinit(); PermissionItemsHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

PermissionItemsHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

PermissionItemsHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PermissionItemsHelperFactory.jfields(this)
    invisible(this)
}
PermissionItemsHelperFactory.jnew_0 <- function() { this <- JR.newObject(PermissionItemsHelperFactory.jclass); PermissionItemsHelperFactory.jinit_0(this); this }

PermissionItemsHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(PermissionItemsHelperFactory.jstatic_FACTORYNAME(), PermissionItemsHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(PermissionItemsHelperFactory.jclass, "jm_getInstance_2", PermissionItemsHelperFactory.jvm_getInstance_2)



