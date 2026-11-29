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

SpecialItemsRequestHelperFactory.jclass <- JR.newClass("SpecialItemsRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
SpecialItemsRequestHelperFactory.jcell_CLASSNAME <- NULL
SpecialItemsRequestHelperFactory.jcell_FACTORYNAME <- NULL
SpecialItemsRequestHelperFactory.jclinitDone <- FALSE
SpecialItemsRequestHelperFactory.jclinit <- function() {
    if (!SpecialItemsRequestHelperFactory.jclinitDone) {
        SpecialItemsRequestHelperFactory.jclinitDone <<- TRUE
        SpecialItemsRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.SpecialItemsRequestHelper"
        SpecialItemsRequestHelperFactory.jcell_FACTORYNAME <<- "SpecialItemsRequestHelperFactory"
    }
    invisible(NULL)
}
SpecialItemsRequestHelperFactory.jstatic_CLASSNAME <- function() { SpecialItemsRequestHelperFactory.jclinit(); SpecialItemsRequestHelperFactory.jcell_CLASSNAME }
SpecialItemsRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { SpecialItemsRequestHelperFactory.jclinit(); SpecialItemsRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
SpecialItemsRequestHelperFactory.jstatic_FACTORYNAME <- function() { SpecialItemsRequestHelperFactory.jclinit(); SpecialItemsRequestHelperFactory.jcell_FACTORYNAME }
SpecialItemsRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { SpecialItemsRequestHelperFactory.jclinit(); SpecialItemsRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

SpecialItemsRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

SpecialItemsRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    SpecialItemsRequestHelperFactory.jfields(this)
    invisible(this)
}
SpecialItemsRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(SpecialItemsRequestHelperFactory.jclass); SpecialItemsRequestHelperFactory.jinit_0(this); this }

SpecialItemsRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(SpecialItemsRequestHelperFactory.jstatic_FACTORYNAME(), SpecialItemsRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(SpecialItemsRequestHelperFactory.jclass, "jm_getInstance_2", SpecialItemsRequestHelperFactory.jvm_getInstance_2)



