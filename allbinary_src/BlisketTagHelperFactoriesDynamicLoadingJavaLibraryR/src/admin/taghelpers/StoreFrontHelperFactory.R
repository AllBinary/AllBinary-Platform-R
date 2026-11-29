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

StoreFrontHelperFactory.jclass <- JR.newClass("StoreFrontHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
StoreFrontHelperFactory.jcell_CLASSNAME <- NULL
StoreFrontHelperFactory.jcell_FACTORYNAME <- NULL
StoreFrontHelperFactory.jclinitDone <- FALSE
StoreFrontHelperFactory.jclinit <- function() {
    if (!StoreFrontHelperFactory.jclinitDone) {
        StoreFrontHelperFactory.jclinitDone <<- TRUE
        StoreFrontHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.StoreFrontHelper"
        StoreFrontHelperFactory.jcell_FACTORYNAME <<- "StoreFrontHelperFactory"
    }
    invisible(NULL)
}
StoreFrontHelperFactory.jstatic_CLASSNAME <- function() { StoreFrontHelperFactory.jclinit(); StoreFrontHelperFactory.jcell_CLASSNAME }
StoreFrontHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { StoreFrontHelperFactory.jclinit(); StoreFrontHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
StoreFrontHelperFactory.jstatic_FACTORYNAME <- function() { StoreFrontHelperFactory.jclinit(); StoreFrontHelperFactory.jcell_FACTORYNAME }
StoreFrontHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { StoreFrontHelperFactory.jclinit(); StoreFrontHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

StoreFrontHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

StoreFrontHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    StoreFrontHelperFactory.jfields(this)
    invisible(this)
}
StoreFrontHelperFactory.jnew_0 <- function() { this <- JR.newObject(StoreFrontHelperFactory.jclass); StoreFrontHelperFactory.jinit_0(this); this }

StoreFrontHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(StoreFrontHelperFactory.jstatic_FACTORYNAME(), StoreFrontHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(StoreFrontHelperFactory.jclass, "jm_getInstance_2", StoreFrontHelperFactory.jvm_getInstance_2)



