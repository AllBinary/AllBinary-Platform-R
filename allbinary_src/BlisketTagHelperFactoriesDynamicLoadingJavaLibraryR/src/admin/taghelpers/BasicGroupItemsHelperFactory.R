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

BasicGroupItemsHelperFactory.jclass <- JR.newClass("BasicGroupItemsHelperFactory", function() JObject.jclass, function() list(TagHelperFactoryInterface.jclass),
    list(), FALSE)
BasicGroupItemsHelperFactory.jcell_CLASSNAME <- NULL
BasicGroupItemsHelperFactory.jcell_FACTORYNAME <- NULL
BasicGroupItemsHelperFactory.jclinitDone <- FALSE
BasicGroupItemsHelperFactory.jclinit <- function() {
    if (!BasicGroupItemsHelperFactory.jclinitDone) {
        BasicGroupItemsHelperFactory.jclinitDone <<- TRUE
        BasicGroupItemsHelperFactory.jcell_CLASSNAME <<- "admin.taghelpers.BasicGroupItemsHelper"
        BasicGroupItemsHelperFactory.jcell_FACTORYNAME <<- "BasicGroupItemsHelperFactory"
    }
    invisible(NULL)
}
BasicGroupItemsHelperFactory.jstatic_CLASSNAME <- function() { BasicGroupItemsHelperFactory.jclinit(); BasicGroupItemsHelperFactory.jcell_CLASSNAME }
BasicGroupItemsHelperFactory.jsetstatic_CLASSNAME <- function(jvalue) { BasicGroupItemsHelperFactory.jclinit(); BasicGroupItemsHelperFactory.jcell_CLASSNAME <<- jvalue; invisible(jvalue) }
BasicGroupItemsHelperFactory.jstatic_FACTORYNAME <- function() { BasicGroupItemsHelperFactory.jclinit(); BasicGroupItemsHelperFactory.jcell_FACTORYNAME }
BasicGroupItemsHelperFactory.jsetstatic_FACTORYNAME <- function(jvalue) { BasicGroupItemsHelperFactory.jclinit(); BasicGroupItemsHelperFactory.jcell_FACTORYNAME <<- jvalue; invisible(jvalue) }

BasicGroupItemsHelperFactory.jfields <- function(this) {
    invisible(NULL)
}

BasicGroupItemsHelperFactory.jinit_0 <- function(this) {
    JObject.jinit_0(this)
    BasicGroupItemsHelperFactory.jfields(this)
    invisible(this)
}
BasicGroupItemsHelperFactory.jnew_0 <- function() { this <- JR.newObject(BasicGroupItemsHelperFactory.jclass); BasicGroupItemsHelperFactory.jinit_0(this); this }

BasicGroupItemsHelperFactory.jvm_getInstance_2 <- function(this, hashMap, pageContext) {
        return(HelperFactory.jm_getInstance_4(BasicGroupItemsHelperFactory.jstatic_FACTORYNAME(), BasicGroupItemsHelperFactory.jstatic_CLASSNAME(), hashMap, pageContext))
}
JR.defineMethod(BasicGroupItemsHelperFactory.jclass, "jm_getInstance_2", BasicGroupItemsHelperFactory.jvm_getInstance_2)



