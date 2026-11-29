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

StoreFrontsHelperFactory.jclass <- JR.newClass("StoreFrontsHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
StoreFrontsHelperFactory.jcell_CLASSNAME <- NULL
StoreFrontsHelperFactory.jcell_FACTORYNAME <- NULL
StoreFrontsHelperFactory.jclinitDone <- FALSE
StoreFrontsHelperFactory.jclinit <- function() {
    if (!StoreFrontsHelperFactory.jclinitDone) {
        StoreFrontsHelperFactory.jclinitDone <<- TRUE
        StoreFrontsHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.StoreFrontsHelper"
        StoreFrontsHelperFactory.jcell_FACTORYNAME <<- "StoreFrontsHelperFactory"
    }
    invisible(NULL)
}
StoreFrontsHelperFactory.jstatic_CLASSNAME <- function() { StoreFrontsHelperFactory.jclinit(); StoreFrontsHelperFactory.jcell_CLASSNAME }
StoreFrontsHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { StoreFrontsHelperFactory.jclinit(); StoreFrontsHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
StoreFrontsHelperFactory.jstatic_FACTORYNAME <- function() { StoreFrontsHelperFactory.jclinit(); StoreFrontsHelperFactory.jcell_FACTORYNAME }
StoreFrontsHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { StoreFrontsHelperFactory.jclinit(); StoreFrontsHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

StoreFrontsHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

StoreFrontsHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontsHelperFactory.jfields(this)
    invisible(this)
}
StoreFrontsHelperFactory.jnew_0 <- function() { this <- JR.newObject(StoreFrontsHelperFactory.jclass); StoreFrontsHelperFactory.jinit_0(this); this }

StoreFrontsHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(StoreFrontsHelperFactory.jstatic_FACTORYNAME(), StoreFrontsHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(StoreFrontsHelperFactory.jclass, "jm_getInstance_2", StoreFrontsHelperFactory.jvm_getInstance_2)



