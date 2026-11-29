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

BasketHelperFactory.jclass <- JR.newClass("BasketHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
BasketHelperFactory.jcell_CLASSNAME <- NULL
BasketHelperFactory.jcell_FACTORYNAME <- NULL
BasketHelperFactory.jclinitDone <- FALSE
BasketHelperFactory.jclinit <- function() {
    if (!BasketHelperFactory.jclinitDone) {
        BasketHelperFactory.jclinitDone <<- TRUE
        BasketHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.BasketHelper"
        BasketHelperFactory.jcell_FACTORYNAME <<- "BasketHelperFactory"
    }
    invisible(NULL)
}
BasketHelperFactory.jstatic_CLASSNAME <- function() { BasketHelperFactory.jclinit(); BasketHelperFactory.jcell_CLASSNAME }
BasketHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { BasketHelperFactory.jclinit(); BasketHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
BasketHelperFactory.jstatic_FACTORYNAME <- function() { BasketHelperFactory.jclinit(); BasketHelperFactory.jcell_FACTORYNAME }
BasketHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { BasketHelperFactory.jclinit(); BasketHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

BasketHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

BasketHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasketHelperFactory.jfields(this)
    invisible(this)
}
BasketHelperFactory.jnew_0 <- function() { this <- JR.newObject(BasketHelperFactory.jclass); BasketHelperFactory.jinit_0(this); this }

BasketHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(BasketHelperFactory.jstatic_FACTORYNAME(), BasketHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(BasketHelperFactory.jclass, "jm_getInstance_2", BasketHelperFactory.jvm_getInstance_2)



