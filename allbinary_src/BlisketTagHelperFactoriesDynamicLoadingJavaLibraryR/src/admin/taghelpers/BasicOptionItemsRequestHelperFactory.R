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

BasicOptionItemsRequestHelperFactory.jclass <- JR.newClass("BasicOptionItemsRequestHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME <- NULL
BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME <- NULL
BasicOptionItemsRequestHelperFactory.jclinitDone <- FALSE
BasicOptionItemsRequestHelperFactory.jclinit <- function() {
    if (!BasicOptionItemsRequestHelperFactory.jclinitDone) {
        BasicOptionItemsRequestHelperFactory.jclinitDone <<- TRUE
        BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.BasicOptionItemsRequestHelper"
        BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME <<- "BasicOptionItemsRequestHelperFactory"
    }
    invisible(NULL)
}
BasicOptionItemsRequestHelperFactory.jstatic_CLASSNAME <- function() { BasicOptionItemsRequestHelperFactory.jclinit(); BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME }
BasicOptionItemsRequestHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { BasicOptionItemsRequestHelperFactory.jclinit(); BasicOptionItemsRequestHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
BasicOptionItemsRequestHelperFactory.jstatic_FACTORYNAME <- function() { BasicOptionItemsRequestHelperFactory.jclinit(); BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME }
BasicOptionItemsRequestHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { BasicOptionItemsRequestHelperFactory.jclinit(); BasicOptionItemsRequestHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

BasicOptionItemsRequestHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

BasicOptionItemsRequestHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicOptionItemsRequestHelperFactory.jfields(this)
    invisible(this)
}
BasicOptionItemsRequestHelperFactory.jnew_0 <- function() { this <- JR.newObject(BasicOptionItemsRequestHelperFactory.jclass); BasicOptionItemsRequestHelperFactory.jinit_0(this); this }

BasicOptionItemsRequestHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(BasicOptionItemsRequestHelperFactory.jstatic_FACTORYNAME(), BasicOptionItemsRequestHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(BasicOptionItemsRequestHelperFactory.jclass, "jm_getInstance_2", BasicOptionItemsRequestHelperFactory.jvm_getInstance_2)



