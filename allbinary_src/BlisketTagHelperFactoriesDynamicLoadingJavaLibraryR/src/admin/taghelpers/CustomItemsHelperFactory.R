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

CustomItemsHelperFactory.jclass <- JR.newClass("CustomItemsHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
CustomItemsHelperFactory.jcell_CLASSNAME <- NULL
CustomItemsHelperFactory.jcell_FACTORYNAME <- NULL
CustomItemsHelperFactory.jclinitDone <- FALSE
CustomItemsHelperFactory.jclinit <- function() {
    if (!CustomItemsHelperFactory.jclinitDone) {
        CustomItemsHelperFactory.jclinitDone <<- TRUE
        CustomItemsHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.CustomItemsHelper"
        CustomItemsHelperFactory.jcell_FACTORYNAME <<- "CustomItemselperFactory"
    }
    invisible(NULL)
}
CustomItemsHelperFactory.jstatic_CLASSNAME <- function() { CustomItemsHelperFactory.jclinit(); CustomItemsHelperFactory.jcell_CLASSNAME }
CustomItemsHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { CustomItemsHelperFactory.jclinit(); CustomItemsHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
CustomItemsHelperFactory.jstatic_FACTORYNAME <- function() { CustomItemsHelperFactory.jclinit(); CustomItemsHelperFactory.jcell_FACTORYNAME }
CustomItemsHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { CustomItemsHelperFactory.jclinit(); CustomItemsHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

CustomItemsHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

CustomItemsHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    CustomItemsHelperFactory.jfields(this)
    invisible(this)
}
CustomItemsHelperFactory.jnew_0 <- function() { this <- JR.newObject(CustomItemsHelperFactory.jclass); CustomItemsHelperFactory.jinit_0(this); this }

CustomItemsHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(CustomItemsHelperFactory.jstatic_FACTORYNAME(), CustomItemsHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(CustomItemsHelperFactory.jclass, "jm_getInstance_2", CustomItemsHelperFactory.jvm_getInstance_2)



