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

StoreFrontsRequestHelperFactory.jclass <- JR.newClass("StoreFrontsRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
StoreFrontsRequestHelperFactory.jcell_CLASSNAME <- NULL
StoreFrontsRequestHelperFactory.jcell_FACTORYNAME <- NULL
StoreFrontsRequestHelperFactory.jclinitDone <- FALSE
StoreFrontsRequestHelperFactory.jclinit <- function() {
    if (!StoreFrontsRequestHelperFactory.jclinitDone) {
        StoreFrontsRequestHelperFactory.jclinitDone <<- TRUE
        StoreFrontsRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.StoreFrontsRequestHelper"
        StoreFrontsRequestHelperFactory.jcell_FACTORYNAME <<- "StoreFrontsRequestHelperFactory"
    }
    invisible(NULL)
}
StoreFrontsRequestHelperFactory.jstatic_CLASSNAME <- function() { StoreFrontsRequestHelperFactory.jclinit(); StoreFrontsRequestHelperFactory.jcell_CLASSNAME }
StoreFrontsRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { StoreFrontsRequestHelperFactory.jclinit(); StoreFrontsRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
StoreFrontsRequestHelperFactory.jstatic_FACTORYNAME <- function() { StoreFrontsRequestHelperFactory.jclinit(); StoreFrontsRequestHelperFactory.jcell_FACTORYNAME }
StoreFrontsRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { StoreFrontsRequestHelperFactory.jclinit(); StoreFrontsRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

StoreFrontsRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

StoreFrontsRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontsRequestHelperFactory.jfields(this)
    invisible(this)
}
StoreFrontsRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(StoreFrontsRequestHelperFactory.jclass); StoreFrontsRequestHelperFactory.jinit_0(this); this }

StoreFrontsRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(StoreFrontsRequestHelperFactory.jstatic_FACTORYNAME(), StoreFrontsRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(StoreFrontsRequestHelperFactory.jclass, "jm_getInstance_2", StoreFrontsRequestHelperFactory.jvm_getInstance_2)



