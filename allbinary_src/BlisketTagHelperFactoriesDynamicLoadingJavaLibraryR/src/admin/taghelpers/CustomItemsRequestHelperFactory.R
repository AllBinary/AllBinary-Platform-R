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

CustomItemsRequestHelperFactory.jclass <- JR.newClass("CustomItemsRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
CustomItemsRequestHelperFactory.jcell_CLASSNAME <- NULL
CustomItemsRequestHelperFactory.jcell_FACTORYNAME <- NULL
CustomItemsRequestHelperFactory.jclinitDone <- FALSE
CustomItemsRequestHelperFactory.jclinit <- function() {
    if (!CustomItemsRequestHelperFactory.jclinitDone) {
        CustomItemsRequestHelperFactory.jclinitDone <<- TRUE
        CustomItemsRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.CustomItemsRequestHelper"
        CustomItemsRequestHelperFactory.jcell_FACTORYNAME <<- "CustomItemsRequestHelperFactory"
    }
    invisible(NULL)
}
CustomItemsRequestHelperFactory.jstatic_CLASSNAME <- function() { CustomItemsRequestHelperFactory.jclinit(); CustomItemsRequestHelperFactory.jcell_CLASSNAME }
CustomItemsRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { CustomItemsRequestHelperFactory.jclinit(); CustomItemsRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
CustomItemsRequestHelperFactory.jstatic_FACTORYNAME <- function() { CustomItemsRequestHelperFactory.jclinit(); CustomItemsRequestHelperFactory.jcell_FACTORYNAME }
CustomItemsRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { CustomItemsRequestHelperFactory.jclinit(); CustomItemsRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

CustomItemsRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

CustomItemsRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomItemsRequestHelperFactory.jfields(this)
    invisible(this)
}
CustomItemsRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(CustomItemsRequestHelperFactory.jclass); CustomItemsRequestHelperFactory.jinit_0(this); this }

CustomItemsRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(CustomItemsRequestHelperFactory.jstatic_FACTORYNAME(), CustomItemsRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(CustomItemsRequestHelperFactory.jclass, "jm_getInstance_2", CustomItemsRequestHelperFactory.jvm_getInstance_2)



