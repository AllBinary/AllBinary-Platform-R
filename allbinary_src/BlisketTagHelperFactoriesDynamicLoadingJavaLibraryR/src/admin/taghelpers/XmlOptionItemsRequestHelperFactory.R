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

XmlOptionItemsRequestHelperFactory.jclass <- JR.newClass("XmlOptionItemsRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME <- NULL
XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME <- NULL
XmlOptionItemsRequestHelperFactory.jclinitDone <- FALSE
XmlOptionItemsRequestHelperFactory.jclinit <- function() {
    if (!XmlOptionItemsRequestHelperFactory.jclinitDone) {
        XmlOptionItemsRequestHelperFactory.jclinitDone <<- TRUE
        XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.XmlOptionItemsRequestHelper"
        XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME <<- "XmlOptionHelperFactory"
    }
    invisible(NULL)
}
XmlOptionItemsRequestHelperFactory.jstatic_CLASSNAME <- function() { XmlOptionItemsRequestHelperFactory.jclinit(); XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME }
XmlOptionItemsRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { XmlOptionItemsRequestHelperFactory.jclinit(); XmlOptionItemsRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
XmlOptionItemsRequestHelperFactory.jstatic_FACTORYNAME <- function() { XmlOptionItemsRequestHelperFactory.jclinit(); XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME }
XmlOptionItemsRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { XmlOptionItemsRequestHelperFactory.jclinit(); XmlOptionItemsRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

XmlOptionItemsRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

XmlOptionItemsRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    XmlOptionItemsRequestHelperFactory.jfields(this)
    invisible(this)
}
XmlOptionItemsRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(XmlOptionItemsRequestHelperFactory.jclass); XmlOptionItemsRequestHelperFactory.jinit_0(this); this }

XmlOptionItemsRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(XmlOptionItemsRequestHelperFactory.jstatic_FACTORYNAME(), XmlOptionItemsRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(XmlOptionItemsRequestHelperFactory.jclass, "jm_getInstance_2", XmlOptionItemsRequestHelperFactory.jvm_getInstance_2)



