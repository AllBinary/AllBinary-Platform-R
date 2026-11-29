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

BasicGroupItemsRequestHelperFactory.jclass <- JR.newClass("BasicGroupItemsRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME <- NULL
BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME <- NULL
BasicGroupItemsRequestHelperFactory.jclinitDone <- FALSE
BasicGroupItemsRequestHelperFactory.jclinit <- function() {
    if (!BasicGroupItemsRequestHelperFactory.jclinitDone) {
        BasicGroupItemsRequestHelperFactory.jclinitDone <<- TRUE
        BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.BasicGroupItemsRequestHelper"
        BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME <<- "BasicGroupItemsRequestHelperFactory"
    }
    invisible(NULL)
}
BasicGroupItemsRequestHelperFactory.jstatic_CLASSNAME <- function() { BasicGroupItemsRequestHelperFactory.jclinit(); BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME }
BasicGroupItemsRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { BasicGroupItemsRequestHelperFactory.jclinit(); BasicGroupItemsRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
BasicGroupItemsRequestHelperFactory.jstatic_FACTORYNAME <- function() { BasicGroupItemsRequestHelperFactory.jclinit(); BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME }
BasicGroupItemsRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { BasicGroupItemsRequestHelperFactory.jclinit(); BasicGroupItemsRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

BasicGroupItemsRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

BasicGroupItemsRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicGroupItemsRequestHelperFactory.jfields(this)
    invisible(this)
}
BasicGroupItemsRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(BasicGroupItemsRequestHelperFactory.jclass); BasicGroupItemsRequestHelperFactory.jinit_0(this); this }

BasicGroupItemsRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(BasicGroupItemsRequestHelperFactory.jstatic_FACTORYNAME(), BasicGroupItemsRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(BasicGroupItemsRequestHelperFactory.jclass, "jm_getInstance_2", BasicGroupItemsRequestHelperFactory.jvm_getInstance_2)



