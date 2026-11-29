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

PermissionItemsRequestHelperFactory.jclass <- JR.newClass("PermissionItemsRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
PermissionItemsRequestHelperFactory.jcell_CLASSNAME <- NULL
PermissionItemsRequestHelperFactory.jcell_FACTORYNAME <- NULL
PermissionItemsRequestHelperFactory.jclinitDone <- FALSE
PermissionItemsRequestHelperFactory.jclinit <- function() {
    if (!PermissionItemsRequestHelperFactory.jclinitDone) {
        PermissionItemsRequestHelperFactory.jclinitDone <<- TRUE
        PermissionItemsRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.PermissionItemsRequestHelper"
        PermissionItemsRequestHelperFactory.jcell_FACTORYNAME <<- "PermissionItemsRequestHelperFactory"
    }
    invisible(NULL)
}
PermissionItemsRequestHelperFactory.jstatic_CLASSNAME <- function() { PermissionItemsRequestHelperFactory.jclinit(); PermissionItemsRequestHelperFactory.jcell_CLASSNAME }
PermissionItemsRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { PermissionItemsRequestHelperFactory.jclinit(); PermissionItemsRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
PermissionItemsRequestHelperFactory.jstatic_FACTORYNAME <- function() { PermissionItemsRequestHelperFactory.jclinit(); PermissionItemsRequestHelperFactory.jcell_FACTORYNAME }
PermissionItemsRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { PermissionItemsRequestHelperFactory.jclinit(); PermissionItemsRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

PermissionItemsRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

PermissionItemsRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    PermissionItemsRequestHelperFactory.jfields(this)
    invisible(this)
}
PermissionItemsRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(PermissionItemsRequestHelperFactory.jclass); PermissionItemsRequestHelperFactory.jinit_0(this); this }

PermissionItemsRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(PermissionItemsRequestHelperFactory.jstatic_FACTORYNAME(), PermissionItemsRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(PermissionItemsRequestHelperFactory.jclass, "jm_getInstance_2", PermissionItemsRequestHelperFactory.jvm_getInstance_2)



