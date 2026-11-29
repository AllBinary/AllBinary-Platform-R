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

BasketRequestHelperFactory.jclass <- JR.newClass("BasketRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
BasketRequestHelperFactory.jcell_CLASSNAME <- NULL
BasketRequestHelperFactory.jcell_FACTORYNAME <- NULL
BasketRequestHelperFactory.jclinitDone <- FALSE
BasketRequestHelperFactory.jclinit <- function() {
    if (!BasketRequestHelperFactory.jclinitDone) {
        BasketRequestHelperFactory.jclinitDone <<- TRUE
        BasketRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.BasketRequestHelper"
        BasketRequestHelperFactory.jcell_FACTORYNAME <<- "BasketRequestHelperFactory"
    }
    invisible(NULL)
}
BasketRequestHelperFactory.jstatic_CLASSNAME <- function() { BasketRequestHelperFactory.jclinit(); BasketRequestHelperFactory.jcell_CLASSNAME }
BasketRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { BasketRequestHelperFactory.jclinit(); BasketRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
BasketRequestHelperFactory.jstatic_FACTORYNAME <- function() { BasketRequestHelperFactory.jclinit(); BasketRequestHelperFactory.jcell_FACTORYNAME }
BasketRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { BasketRequestHelperFactory.jclinit(); BasketRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

BasketRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

BasketRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasketRequestHelperFactory.jfields(this)
    invisible(this)
}
BasketRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(BasketRequestHelperFactory.jclass); BasketRequestHelperFactory.jinit_0(this); this }

BasketRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(BasketRequestHelperFactory.jstatic_FACTORYNAME(), BasketRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(BasketRequestHelperFactory.jclass, "jm_getInstance_2", BasketRequestHelperFactory.jvm_getInstance_2)



