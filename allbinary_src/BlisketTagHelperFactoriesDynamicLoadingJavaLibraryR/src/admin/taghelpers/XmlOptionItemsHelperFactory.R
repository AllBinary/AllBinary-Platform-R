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

XmlOptionItemsHelperFactory.jclass <- JR.newClass("XmlOptionItemsHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
XmlOptionItemsHelperFactory.jcell_CLASSNAME <- NULL
XmlOptionItemsHelperFactory.jcell_FACTORYNAME <- NULL
XmlOptionItemsHelperFactory.jclinitDone <- FALSE
XmlOptionItemsHelperFactory.jclinit <- function() {
    if (!XmlOptionItemsHelperFactory.jclinitDone) {
        XmlOptionItemsHelperFactory.jclinitDone <<- TRUE
        XmlOptionItemsHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.XmlOptionItemsHelper"
        XmlOptionItemsHelperFactory.jcell_FACTORYNAME <<- "XmlOptionHelperFactory"
    }
    invisible(NULL)
}
XmlOptionItemsHelperFactory.jstatic_CLASSNAME <- function() { XmlOptionItemsHelperFactory.jclinit(); XmlOptionItemsHelperFactory.jcell_CLASSNAME }
XmlOptionItemsHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { XmlOptionItemsHelperFactory.jclinit(); XmlOptionItemsHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
XmlOptionItemsHelperFactory.jstatic_FACTORYNAME <- function() { XmlOptionItemsHelperFactory.jclinit(); XmlOptionItemsHelperFactory.jcell_FACTORYNAME }
XmlOptionItemsHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { XmlOptionItemsHelperFactory.jclinit(); XmlOptionItemsHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

XmlOptionItemsHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

XmlOptionItemsHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    XmlOptionItemsHelperFactory.jfields(this)
    invisible(this)
}
XmlOptionItemsHelperFactory.jnew_0 <- function() { this <- JR.newObject(XmlOptionItemsHelperFactory.jclass); XmlOptionItemsHelperFactory.jinit_0(this); this }

XmlOptionItemsHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(XmlOptionItemsHelperFactory.jstatic_FACTORYNAME(), XmlOptionItemsHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(XmlOptionItemsHelperFactory.jclass, "jm_getInstance_2", XmlOptionItemsHelperFactory.jvm_getInstance_2)



